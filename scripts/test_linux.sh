#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
packages=(dist/*.run)
[[ ${#packages[@]} == 1 ]]
setup=${packages[0]}
(cd dist && sha256sum -c "$(basename "$setup").sha256")
"$setup" --check
testdir=$(mktemp -d)
trap 'rm -rf -- "$testdir"' EXIT
export XDG_DATA_HOME="$testdir/Тест LoreDub" XDG_CONFIG_HOME="$testdir/config" XDG_CACHE_HOME="$testdir/cache"
"$setup" --install
app="$XDG_DATA_HOME/LoreDub"
test -s "$XDG_DATA_HOME/applications/io.github.hecatoncheir.lore_dub.desktop"
test ! -f "$app/data/flutter_assets/kernel_blob.bin"
python="$app/runtime/python/bin/python3"
test -x "$app/runtime/gigaedge/loredub_edge"
ldd "$app/runtime/gigaedge/loredub_edge" | grep -F "$app/runtime/gigaedge/libonnxruntime.so.1"
"$app/runtime/whisper/whisper-cli" --help > /dev/null 2>&1
"$python" -I -m unittest discover -s test/runtime
"$python" -I "$app/data/flutter_assets/assets/runtime/inference_worker.py" \
  --embed-only --work-directory "$testdir" </dev/null > "$testdir/worker.log"
grep '"type": "ready"' "$testdir/worker.log"
"$python" -I scripts/test_linux_audio.py "$app/lib/liblore_dub_native.so"
NO_AT_BRIDGE=1 LOREDUB_SMOKE_TEST=1 timeout 30s "$app/lore_dub" 2>&1 | tee "$testdir/app.log"
grep -q 'LoreDub first frame' "$testdir/app.log"
if grep -E 'Unhandled Exception|ERROR:flutter|Failed to load dynamic library' "$testdir/app.log"; then exit 1; fi
