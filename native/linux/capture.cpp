// SPDX-License-Identifier: MIT
#include "pulse.h"

#include "abi_buffer.h"
#include "event_queue.h"
#include "flat_json.h"
#include "lore_dub_native.h"
#include "phrase_segmenter.h"
#include "wave_file.h"

#include <mutex>
#include <thread>

namespace {
using namespace capture;
std::mutex recording;
PhraseSegmenter phrases;
bool held = false;
bool paused = false;
std::string directory;
uint64_t serial = 0;
// std::jthread из GCC 16 требует libstdc++ новее, чем в Ubuntu 24.04.
struct CaptureReader {
  std::atomic<bool> stopped{false};
  std::thread thread;

  void Stop() {
    stopped = true;
    if (thread.joinable()) thread.join();
  }

  ~CaptureReader() { Stop(); }
};
CaptureReader reader;

void Finish() {
  auto samples = phrases.Finish(held, Clock::now());
  if (!samples) return;
  const auto file = directory + "/segment-" + std::to_string(++serial) + ".wav";
  if (wave_file::WriteMono(file, std::move(*samples), kSampleRate)) {
    EventJson("audioSegment").Text("path", file).Push();
  } else {
    PushError("Не удалось записать звуковой фрагмент");
  }
}

bool Read(pa_stream* stream, bool system) {
  std::lock_guard lock(recording);
  const void* data = nullptr;
  size_t bytes = 0;
  if (pa_stream_peek(stream, &data, &bytes) < 0) return false;
  if (bytes != 0) {
    // При записи общего выхода пропускаем собственную озвучку.
    const bool silent = !data || (system && audio::playing > 0);
    const auto* samples = static_cast<const int16_t*>(data);
    const size_t count = bytes / sizeof(int16_t);
    const double threshold = kSpeechRms * audio::gain.load();
    const bool voiced = PacketRms(samples, count, silent) >= threshold;
    if (!paused) phrases.Feed(samples, count, silent, voiced, Clock::now());
    pa_stream_drop(stream);
  }
  Finish();
  return true;
}

void Capture(std::unique_ptr<audio::Pulse> pulse, bool system) {
  while (!reader.stopped) {
    if (!pulse->Pump() || pa_stream_get_state(pulse->stream()) != PA_STREAM_READY ||
        !Read(pulse->stream(), system)) {
      PushError("Звуковой поток остановлен. Выберите игру заново.");
      return;
    }
  }
}
}  // namespace

int32_t ld_start(const char* json) {
  if (reader.thread.joinable()) return -3;
  if (!json) return -5;
  const auto config = flat_json::Object::Parse(json);
  if (config.String("captureMode") != "audio") return -2;
  const bool system = config.String("audioSource") == "system";
  const auto pid = config.Unsigned("processId");
  directory = config.String("captureDirectory");
  if (directory.empty() || (!system && !pid)) return -5;
  auto pulse = std::make_unique<audio::Pulse>();
  if (!pulse->Connect()) return -6;
  if (!pulse->Monitor(system ? 0 : pid)) return system ? -6 : -14;
  paused = held = false;
  phrases = {};
  reader.stopped = false;
  reader.thread = std::thread(Capture, std::move(pulse), system);
  EventJson("state").Text("state", "listening").Push();
  return 0;
}

int32_t ld_stop() {
  reader.Stop();
  ld_stop_wave();
  ld_restore_process_volumes();
  EventJson("state").Text("state", "idle").Push();
  return 0;
}

int32_t ld_hold_take(int32_t holding) {
  std::lock_guard lock(recording);
  held = holding != 0;
  if (held) phrases = {};
  const auto count = phrases.Gathered();
  Finish();
  return count < kMinimumSpeechSamples ? 0 : static_cast<int32_t>(count * 1000 / kSampleRate);
}

int32_t ld_set_paused(int32_t value) {
  std::lock_guard lock(recording);
  paused = value != 0;
  phrases = {};
  return 0;
}

int32_t ld_poll_event_json(char* output, int32_t capacity) { return PopEvent(output, capacity); }
int32_t ld_abi_version() { return 1; }
int32_t ld_set_hotkeys(const char*) { return -2; }
int32_t ld_show_frame(const char*) { return -2; }
int32_t ld_hide_frame() { return 0; }

int32_t ld_list_monitors_json(char* output, int32_t capacity) {
  return WriteString("[]", output, capacity);
}

int32_t ld_probe_graphics_json(char* output, int32_t capacity) {
  return WriteString(R"({"adapters":[],"cudaDriver":false,"vulkanLoader":false})", output, capacity);
}

const char* ld_error_message(int32_t code) {
  switch (code) {
    case 0: return "OK";
    case -2: return "В Linux доступны захват и озвучка звука без Windows OCR и глобальных клавиш";
    case -3: return "Запись уже идёт";
    case -5: return "Не заданы процесс или каталог записи";
    case -6: return "Нет подключения к PulseAudio или PipeWire Pulse";
    case -14: return "Нет звукового потока выбранной игры";
    case -21: return "Не удалось воспроизвести запись";
    case -31: return "Не удалось прочитать звуковой файл";
    case -33: return "Не удалось сохранить запись";
    default: return "Ошибка обработки звука";
  }
}
