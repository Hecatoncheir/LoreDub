// SPDX-License-Identifier: MIT
#pragma once

#include <atomic>
#include <cstddef>
#include <cstdint>
#include <deque>
#include <optional>
#include <utility>
#include <vector>

namespace capture {

// Очередью владеет поток захвата. Управляющий поток только сообщает о готовности.
// До минуты моно 16 кГц (около 1,9 МБ). При переполнении сохраняем начало диалога.
class StartupAudio {
 public:
  using Audio = std::vector<int16_t>;
  void Reset(bool wait) {
    Clear();
    waiting_ = wait;
  }
  void Ready() { waiting_ = false; }

  void Clear() {
    pending_.clear();
    samples_ = 0;
  }

  template <typename Emit>
  void Feed(std::optional<Audio> phrase, Emit emit) {
    if (waiting_) {
      if (phrase && samples_ + phrase->size() <= 60 * 16000) {
        samples_ += phrase->size();
        pending_.push_back(std::move(*phrase));
      }
      return;
    }
    for (auto& saved : pending_) emit(std::move(saved));
    if (!pending_.empty()) Clear();
    if (phrase) emit(std::move(*phrase));
  }

 private:
  std::atomic<bool> waiting_{false};
  std::deque<Audio> pending_;
  std::size_t samples_ = 0;
};

}  // namespace capture
