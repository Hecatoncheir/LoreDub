# SPDX-License-Identifier: MIT

"""Обмен с отдельным процессом OmniVoice без подмены библиотек переводчика."""

import hashlib
import json
import pathlib
import subprocess
import sys

from audio import read_wave_mono


def adapter_path(characters, identifier):
    digest = hashlib.sha256(identifier.encode("utf-8")).hexdigest()
    return pathlib.Path(characters).parent / "characters" / (digest + ".safetensors")


class OmniClient:
    def __init__(self, weights, threads):
        self.command = [
            sys.executable, "-I", "-u", str(pathlib.Path(__file__).with_name("omni_voice.py")),
            "serve", weights, str(threads),
        ]
        self.process = None

    def synthesize(self, text, adapter, path):
        if not self.process or self.process.poll() is not None:
            self.process = subprocess.Popen(
                self.command, stdin=subprocess.PIPE, stdout=subprocess.PIPE, encoding="utf-8"
            )
        request = {"text": text, "adapter": str(adapter), "path": str(path)}
        self.process.stdin.write(json.dumps(request) + "\n")
        self.process.stdin.flush()
        answer = self.process.stdout.readline()
        if not answer:
            raise RuntimeError("OmniVoice завершилась до выдачи звука")
        result = json.loads(answer)
        if result.get("error"):
            raise RuntimeError(result["error"])
        return read_wave_mono(str(path))
