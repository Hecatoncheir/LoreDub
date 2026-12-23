#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
cache="$PWD/build/linux-tools"
runtime="$cache/runtime"
mkdir -p "$runtime/whisper"
export UV_LINK_MODE=copy

prepare_python() {
  local base python
  if ! base=$(uv python find --managed-python 3.11); then
    uv python install --install-dir "$cache/interpreters" --no-bin 3.11
    base=$(UV_PYTHON_INSTALL_DIR="$cache/interpreters" uv python find --managed-python 3.11)
  fi
  cp -a "$(realpath "$(dirname "$(dirname "$base")")")" "$runtime/python"
  python="$runtime/python/bin/python3"
  rm -f "$runtime/python/lib/python3.11/EXTERNALLY-MANAGED"
  uv pip install --python "$python" --index-url https://download.pytorch.org/whl/cpu 'torch==2.7.1+cpu'
  uv pip install --python "$python" -r scripts/linux-requirements.txt
  uv pip install --python "$python" --no-deps g2p-en==2.1.0
  "$python" -I -c 'import torch, ctranslate2, transformers, vosk_tts, onnxruntime, misaki, en_core_web_sm'
}

prepare_whisper() {
  local source="$cache/whisper.cpp" build="$cache/whisper-build"
  if [[ ! -d "$source/.git" ]]; then
    git clone --depth 1 --branch v1.8.2 https://github.com/ggml-org/whisper.cpp.git "$source"
  fi
  [[ $(git -C "$source" rev-parse HEAD) == 4979e04f5dcaccb36057e059bbaed8a2f5288315 ]]
  cmake -S "$source" -B "$build" -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_FLAGS=-fno-math-errno -DCMAKE_CXX_FLAGS=-fno-math-errno \
    -DBUILD_SHARED_LIBS=OFF -DGGML_NATIVE=OFF -DGGML_OPENMP=OFF \
    -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_EXAMPLES=ON
  cmake --build "$build" --parallel 4 --target whisper-cli
  install -m755 "$build/bin/whisper-cli" "$runtime/whisper/"
  install -m644 "$source/LICENSE" "$runtime/whisper/"
}

prepare_whisper
edge="$cache/gigaedge-build"
cmake -S native/gigaedge -B "$edge" -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_COMPILER=clang++
cmake --build "$edge" --parallel 4
cmake --install "$edge" --prefix "$runtime/gigaedge"
fingerprint=$(sha256sum scripts/{prepare_linux_runtime.sh,linux-requirements.txt})
if [[ ! -f "$cache/python.ready" || $(<"$cache/python.ready") != "$fingerprint" || ! -x "$runtime/python/bin/python3" ]]; then
  rm -rf "$runtime/python"
  prepare_python
  echo "$fingerprint" > "$cache/python.ready"
fi

# Вторая версия Transformers видна только отдельному процессу OmniVoice.
omni="$runtime/omni"
uv pip install --target "$omni" --python "$runtime/python/bin/python3" --no-deps \
  --index-url https://download.pytorch.org/whl/cpu 'torchaudio==2.7.1+cpu'
uv pip install --target "$omni" --python "$runtime/python/bin/python3" --no-deps \
  -r scripts/omnivoice-requirements.txt
PYTHONPATH="$omni" "$runtime/python/bin/python3" -c 'from omnivoice import OmniVoice; import peft'
