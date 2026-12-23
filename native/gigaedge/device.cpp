// SPDX-License-Identifier: MIT
#include "device.h"

#include <cstdlib>
#include <stdexcept>
#ifdef _WIN32
#include <windows.h>
#else
#include <dlfcn.h>
#endif

namespace loredub {
namespace {
bool cuda = false;

// Библиотека и поставщики CUDA должны принадлежать одной сборке ONNX Runtime.
// Оставляем её загруженной до выхода процесса, пока существует хотя бы одна сессия.
const OrtApiBase* CudaApi() {
#ifdef _WIN32
  const auto* file = _wgetenv(L"LOREDUB_EDGE_ORT");
  if (!file || !*file) return nullptr;
  const auto module = LoadLibraryExW(file, nullptr, LOAD_WITH_ALTERED_SEARCH_PATH);
  const auto symbol = module ? GetProcAddress(module, "OrtGetApiBase") : nullptr;
#else
  const auto* file = std::getenv("LOREDUB_EDGE_ORT");
  if (!file || !*file) return nullptr;
  const auto module = dlopen(file, RTLD_NOW | RTLD_LOCAL);
  const auto symbol = module ? dlsym(module, "OrtGetApiBase") : nullptr;
#endif
  if (!symbol) throw std::runtime_error("Не удалось открыть ONNX Runtime для CUDA");
  return reinterpret_cast<decltype(&OrtGetApiBase)>(symbol)();
}
}  // namespace

void InitRuntime() {
  const auto* base = CudaApi();
  if (!base) {
    Ort::InitApi();
    return;
  }
  const auto* api = base->GetApi(ORT_API_VERSION);
  if (!api) throw std::runtime_error("Несовместимая версия ONNX Runtime");
  Ort::InitApi(api);
  cuda = true;
}

void ConfigureDevice(Ort::SessionOptions& options) {
  options.AddConfigEntry("session.intra_op.allow_spinning", "0");
  options.AddConfigEntry("session.inter_op.allow_spinning", "0");
  if (!cuda) return;
  OrtCUDAProviderOptions gpu{};
  gpu.arena_extend_strategy = 1;
  gpu.cudnn_conv_algo_search = OrtCudnnConvAlgoSearchHeuristic;
  gpu.do_copy_in_default_stream = 1;
  options.AppendExecutionProvider_CUDA(gpu);
}
}  // namespace loredub
