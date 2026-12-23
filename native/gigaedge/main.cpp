// SPDX-License-Identifier: MIT
#include "device.h"
#include "giga_edge/lib/data_reader/data_reader.h"
#include "giga_edge/modules/tts/interpreter/backends/vits/interpreter.h"

#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

namespace {
// Поток состоит из блоков float32 с длиной в сэмплах. Ноль завершает реплику.
void synthesize(giga_edge::VitsTtsInterpreter& model, const std::string& line) {
  const auto separator = line.find(' ');
  if (separator == std::string::npos || !model.SetVoice(line.substr(0, separator)) ||
      !model.StartSynthesis(line.substr(separator + 1))) {
    throw std::runtime_error("Не удалось начать синтез GigaEdge");
  }
  std::uint32_t count = 0;
  while (!model.IsFinished()) {
    const auto block = model.GetAudioChunk();
    if (block.empty()) continue;
    if (block.size() > 24000 * 180 - count) throw std::length_error("GigaEdge");
    const auto size = static_cast<std::uint32_t>(block.size());
    count += size;
    std::cout.write(reinterpret_cast<const char*>(&size), sizeof(size));
    std::cout.write(reinterpret_cast<const char*>(block.data()), size * sizeof(float));
  }
  const std::uint32_t end = 0;
  std::cout.write(reinterpret_cast<const char*>(&end), sizeof(end)).flush();
}
}  // namespace

int main(int argc, char** argv) try {
#ifdef _WIN32
  _setmode(_fileno(stdout), _O_BINARY);
#endif
  loredub::InitRuntime();
  giga_edge::VitsTtsInterpreterParams params;
  params.voices = {{"voice_1", 0}, {"voice_2", 1}};
  params.voice = "voice_1";
  params.acoustic.models_path = "models";
  params.acoustic.threads = argc == 2 ? std::clamp(std::stoi(argv[1]), 1, 16) : 2;
  params.text_path = "text/ru";
  auto files = giga_edge::CreateDataReader("./");
  giga_edge::VitsTtsInterpreter model;
  if (!model.Initialize(params, files)) return 1;
  std::cout << "ready\n" << std::flush;
  std::string line;
  while (std::getline(std::cin, line)) synthesize(model, line);
  return 0;
} catch (const std::exception& error) {
  std::cerr << "GigaEdge: " << error.what() << '\n';
  return 1;
}
