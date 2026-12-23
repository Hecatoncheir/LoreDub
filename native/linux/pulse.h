// SPDX-License-Identifier: MIT
#pragma once

#include <pulse/pulseaudio.h>

#include <atomic>
#include <chrono>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace audio {

struct Input {
  uint32_t index;
  uint32_t sink;
  uint32_t pid;
  std::string name;
  pa_cvolume volume;
  bool corked;
};

// У каждого потока свой контекст. Сбой звукового сервера не должен подвесить интерфейс.
class Pulse {
 public:
  ~Pulse();
  bool Connect();
  std::vector<Input> Inputs();
  bool SetVolume(uint32_t index, const pa_cvolume& volume);
  bool Monitor(uint32_t pid);
  bool Pump();
  pa_stream* stream() { return stream_.get(); }

 private:
  bool Wait(pa_operation* operation);
  bool ChooseInput(uint32_t pid, std::string& monitor);
  std::unique_ptr<pa_mainloop, decltype(&pa_mainloop_free)> loop_{pa_mainloop_new(), pa_mainloop_free};
  std::unique_ptr<pa_context, decltype(&pa_context_unref)> context_{
      pa_context_new(pa_mainloop_get_api(loop_.get()), "LoreDub"), pa_context_unref};
  std::unique_ptr<pa_stream, decltype(&pa_stream_unref)> stream_{nullptr, pa_stream_unref};
};

extern std::atomic<int> playing;
extern std::atomic<double> gain;

}  // namespace audio
