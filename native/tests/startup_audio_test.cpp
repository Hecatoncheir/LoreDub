// SPDX-License-Identifier: MIT

#include "startup_audio.h"

#include <cassert>
#include <vector>

int main() {
  using Audio = capture::StartupAudio::Audio;
  capture::StartupAudio buffer;
  std::vector<int> heard;
  auto save = [&](Audio audio) { heard.push_back(audio.front()); };
  buffer.Reset(true);
  buffer.Feed(Audio{1}, save);
  buffer.Feed(Audio{2}, save);
  buffer.Feed(Audio(60 * 16000, 3), save);
  assert(heard.empty());
  buffer.Ready();
  buffer.Feed(std::nullopt, save);
  buffer.Feed(Audio{4}, save);
  assert(heard == std::vector<int>({1, 2, 4}));

  buffer.Reset(true);
  buffer.Feed(Audio{5}, save);
  buffer.Clear();
  buffer.Ready();
  buffer.Feed(std::nullopt, save);
  assert(heard.size() == 3);
}
