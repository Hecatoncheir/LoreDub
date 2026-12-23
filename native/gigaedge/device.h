// SPDX-License-Identifier: MIT
#pragma once

#include <onnxruntime/onnxruntime_cxx_api.h>

namespace loredub {
void InitRuntime();
void ConfigureDevice(Ort::SessionOptions& options);
}  // namespace loredub
