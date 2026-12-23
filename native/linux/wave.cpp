// SPDX-License-Identifier: MIT
#include "pulse.h"

#include "lore_dub_native.h"
#include "phrase_segmenter.h"
#include "wave_file.h"

#include <pulse/simple.h>
#include <samplerate.h>
#include <sndfile.h>

#include <numeric>

namespace audio {
std::atomic<int> playing{0};
}  // namespace audio

namespace {
std::atomic<unsigned> generation{0};
using File = std::unique_ptr<SNDFILE, decltype(&sf_close)>;

File Open(const char* path, SF_INFO& info) {
  File file(path ? sf_open(path, SFM_READ, &info) : nullptr, sf_close);
  if (info.channels < 1 || info.channels > 32 || info.samplerate < 1000 ||
      info.samplerate > 384000) return {nullptr, sf_close};
  return file;
}

bool Play(pa_simple* sink, SNDFILE* file, int channels, unsigned start) {
  std::vector<int16_t> buffer(512 * channels);
  while (start == generation) {
    const auto frames = sf_readf_short(file, buffer.data(), 512);
    if (!frames) return !sf_error(file) && pa_simple_drain(sink, nullptr) == 0;
    if (pa_simple_write(sink, buffer.data(), frames * channels * sizeof(int16_t), nullptr) < 0)
      return false;
  }
  pa_simple_flush(sink, nullptr);
  return true;
}

long Mix(void* user, float** output) {
  auto* file = static_cast<SNDFILE*>(user);
  SF_INFO info{};
  sf_command(file, SFC_GET_CURRENT_SF_INFO, &info, sizeof(info));
  thread_local float chunk[1024 * 32];
  const auto count = sf_readf_float(file, chunk, 1024);
  for (int i = 0; i < count; ++i) {
    const auto* frame = chunk + i * info.channels;
    chunk[i] = std::accumulate(frame, frame + info.channels, 0.0f) / info.channels;
  }
  *output = chunk;
  return count;
}
}  // namespace

int32_t ld_play_wave(const char* path) {
  const auto start = generation.load();
  SF_INFO info{};
  auto file = Open(path, info);
  if (!file) return -31;
  const pa_sample_spec spec{PA_SAMPLE_S16LE, static_cast<uint32_t>(info.samplerate),
                            static_cast<uint8_t>(info.channels)};
  const pa_buffer_attr buffer{UINT32_MAX, static_cast<uint32_t>(pa_usec_to_bytes(80000, &spec)),
                              UINT32_MAX, UINT32_MAX, UINT32_MAX};
  std::unique_ptr<pa_simple, decltype(&pa_simple_free)> sink(
      pa_simple_new(nullptr, "LoreDub", PA_STREAM_PLAYBACK, nullptr, "LoreDub", &spec, nullptr,
                    &buffer, nullptr), pa_simple_free);
  if (!sink) return -21;
  ++audio::playing;
  const bool ok = Play(sink.get(), file.get(), info.channels, start);
  --audio::playing;
  return ok ? 0 : -21;
}

int32_t ld_stop_wave() {
  ++generation;
  return audio::playing;
}

int32_t ld_decode_audio(const char* path, const char* target) {
  SF_INFO info{};
  auto file = Open(path, info);
  if (!file || !target) return -31;
  std::unique_ptr<SRC_STATE, decltype(&src_delete)> converter(
      src_callback_new(Mix, SRC_SINC_FASTEST, 1, nullptr, file.get()), src_delete);
  if (!converter) return -31;
  const double ratio = static_cast<double>(capture::kSampleRate) / info.samplerate;
  std::vector<int16_t> samples;
  float buffer[4096];
  while (samples.size() < capture::kSampleRate * 600) {
    const auto frames = src_callback_read(converter.get(), ratio, 4096, buffer);
    if (frames <= 0) break;
    const auto offset = samples.size();
    samples.resize(offset + frames);
    src_float_to_short_array(buffer, samples.data() + offset, static_cast<int>(frames));
  }
  if (samples.empty() || src_error(converter.get()) || sf_error(file.get())) return -31;
  const auto ms = static_cast<int32_t>(samples.size() * 1000 / capture::kSampleRate);
  return wave_file::WriteMono(target, std::move(samples), capture::kSampleRate) ? ms : -33;
}
