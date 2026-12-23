// SPDX-License-Identifier: MIT
#include "pulse.h"

#include "abi_buffer.h"
#include "flat_json.h"
#include "lore_dub_native.h"

#include <unistd.h>

#include <algorithm>
#include <cmath>
#include <map>
#include <mutex>
#include <set>
#include <thread>

namespace audio {
using namespace std::chrono_literals;

std::atomic<double> gain{1.0};

namespace {
std::mutex volume_mutex;
std::map<std::pair<uint32_t, uint32_t>, pa_cvolume> originals;

void AddInput(pa_context*, const pa_sink_input_info* info, int end, void* data) {
  if (end || !info) return;
  const char* pid = pa_proplist_gets(info->proplist, PA_PROP_APPLICATION_PROCESS_ID);
  if (!pid) return;
  uint32_t id = 0;
  if (std::from_chars(pid, pid + std::strlen(pid), id).ec != std::errc() || !id ||
      id == static_cast<uint32_t>(getpid())) return;
  const auto* name = pa_proplist_gets(info->proplist, PA_PROP_APPLICATION_NAME);
  if (!name) name = pa_proplist_gets(info->proplist, PA_PROP_APPLICATION_PROCESS_BINARY);
  if (!name) name = info->name ? info->name : "PID";
  auto& inputs = *static_cast<std::vector<Input>*>(data);
  inputs.push_back({info->index, info->sink, id, name, info->volume,
                    info->corked != 0});
}

void SaveMonitor(pa_context*, const pa_sink_info* sink, int end, void* data) {
  if (!end && sink && sink->monitor_source_name) {
    *static_cast<std::string*>(data) = sink->monitor_source_name;
  }
}
}  // namespace

Pulse::~Pulse() {
  if (stream_) pa_stream_disconnect(stream_.get());
  if (context_) pa_context_disconnect(context_.get());
}

bool Pulse::Pump() {
  const int result = pa_mainloop_iterate(loop_.get(), 0, nullptr);
  if (result == 0) std::this_thread::sleep_for(1ms);
  return result >= 0 && PA_CONTEXT_IS_GOOD(pa_context_get_state(context_.get()));
}

bool Pulse::Connect() {
  if (pa_context_connect(context_.get(), nullptr, PA_CONTEXT_NOAUTOSPAWN, nullptr) < 0) return false;
  const auto limit = std::chrono::steady_clock::now() + 500ms;
  while (pa_context_get_state(context_.get()) != PA_CONTEXT_READY) {
    if (!Pump() || std::chrono::steady_clock::now() > limit) return false;
  }
  return true;
}

bool Pulse::Wait(pa_operation* operation) {
  if (!operation) return false;
  const auto limit = std::chrono::steady_clock::now() + 500ms;
  while (pa_operation_get_state(operation) == PA_OPERATION_RUNNING) {
    if (!Pump() || std::chrono::steady_clock::now() > limit) pa_operation_cancel(operation);
  }
  const bool done = pa_operation_get_state(operation) == PA_OPERATION_DONE;
  pa_operation_unref(operation);
  return done;
}

std::vector<Input> Pulse::Inputs() {
  std::vector<Input> inputs;
  if (!Wait(pa_context_get_sink_input_info_list(context_.get(), AddInput, &inputs))) return {};
  return inputs;
}

bool Pulse::SetVolume(uint32_t index, const pa_cvolume& volume) {
  bool changed = false;
  auto result = [](pa_context*, int ok, void* value) { *static_cast<bool*>(value) = ok != 0; };
  return Wait(pa_context_set_sink_input_volume(context_.get(), index, &volume, result, &changed)) &&
         changed;
}

bool Pulse::ChooseInput(uint32_t pid, std::string& monitor) {
  auto inputs = Inputs();
  std::stable_partition(inputs.begin(), inputs.end(), [](const Input& input) { return !input.corked; });
  for (const auto& input : inputs) {
    if (input.pid != pid) continue;
    if (pa_stream_set_monitor_stream(stream_.get(), input.index) < 0) return false;
    return Wait(pa_context_get_sink_info_by_index(context_.get(), input.sink, SaveMonitor, &monitor)) &&
           !monitor.empty();
  }
  return false;
}

bool Pulse::Monitor(uint32_t pid) {
  const pa_sample_spec format{PA_SAMPLE_S16LE, 16000, 1};
  stream_.reset(pa_stream_new(context_.get(), "LoreDub", &format, nullptr));
  if (!stream_) return false;
  // Никогда не переключаемся с выбранной игры на весь звук или на микрофон.
  std::string monitor;
  if (pid && !ChooseInput(pid, monitor)) return false;
  const char* source = pid ? monitor.c_str() : "@DEFAULT_MONITOR@";
  const pa_buffer_attr buffer{UINT32_MAX, UINT32_MAX, UINT32_MAX, UINT32_MAX, 640};
  if (pa_stream_connect_record(stream_.get(), source, &buffer,
      static_cast<pa_stream_flags_t>(PA_STREAM_ADJUST_LATENCY | PA_STREAM_DONT_MOVE)) < 0) return false;
  const auto limit = std::chrono::steady_clock::now() + 1s;
  while (pa_stream_get_state(stream_.get()) != PA_STREAM_READY) {
    if (!Pump() || !PA_STREAM_IS_GOOD(pa_stream_get_state(stream_.get())) ||
        std::chrono::steady_clock::now() > limit) return false;
  }
  return true;
}

std::string ProcessList() {
  Pulse pulse;
  if (!pulse.Connect()) return "[]";
  std::set<uint32_t> listed;
  std::string json = "[";
  for (const auto& input : pulse.Inputs()) {
    if (!listed.insert(input.pid).second) continue;
    if (json.size() > 1) json += ',';
    json += "{\"pid\":" + std::to_string(input.pid) + ",\"name\":\"" +
            flat_json::Escape(input.name) + "\",\"path\":\"\"}";
  }
  return json + "]";
}

int ChangeVolume(uint32_t pid, float volume) {
  std::lock_guard lock(volume_mutex);
  const bool restore = pid == 0;
  if (restore && originals.empty()) return 0;
  Pulse pulse;
  if (!pulse.Connect()) return -6;
  bool changed = false;
  for (const auto& input : pulse.Inputs()) {
    const auto key = std::make_pair(input.index, input.pid);
    if (restore) {
      if (originals.contains(key)) pulse.SetVolume(input.index, originals.at(key));
      continue;
    }
    if (input.pid != pid) continue;
    auto levels = originals.try_emplace(key, input.volume).first->second;
    const auto factor = pa_sw_volume_from_linear(std::clamp(volume, 0.0f, 1.0f));
    pa_sw_cvolume_multiply_scalar(&levels, &levels, factor);
    changed |= pulse.SetVolume(input.index, levels);
  }
  if (restore) originals.clear();
  gain = changed ? std::max(0.01, static_cast<double>(volume)) : 1.0;
  return (restore || changed) ? 0 : -14;
}
}  // namespace audio

int32_t ld_list_processes_json(char* output, int32_t capacity) {
  return WriteString(audio::ProcessList(), output, capacity);
}

int32_t ld_is_process_loopback_supported() { return audio::Pulse().Connect() ? 1 : 0; }

int32_t ld_set_process_volume(uint32_t pid, float volume) {
  return pid && std::isfinite(volume) ? audio::ChangeVolume(pid, volume) : -5;
}

int32_t ld_restore_process_volumes() { return audio::ChangeVolume(0, 1); }
