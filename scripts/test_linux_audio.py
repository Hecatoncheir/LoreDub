# SPDX-License-Identifier: MIT
"""Проверка с отдельным виртуальным выходом, без записи звука рабочего стола."""

import ctypes
import json
import math
import os
import subprocess
import sys
import tempfile
import time
import wave
from array import array
from pathlib import Path


def pulse(*args):
    return subprocess.check_output(["pactl", *args], text=True).strip()


def tone(path):
    silence = bytes(32000)
    samples = array("h", (int(8000 * math.sin(i * 2 * math.pi * 440 / 16000)) for i in range(16000)))
    with wave.open(str(path), "wb") as file:
        file.setparams((1, 2, 16000, 0, "NONE", ""))
        file.writeframes(silence + samples.tobytes() + silence * 2)


def read_json(function):
    data = ctypes.create_string_buffer(65536)
    length = function(data, len(data))
    assert 0 <= length < len(data)
    return json.loads(data.value) if length else {}


def wait_for_segment(lib):
    deadline = time.monotonic() + 10
    while time.monotonic() < deadline:
        event = read_json(lib.ld_poll_event_json)
        assert event.get("type") != "error", event
        if event.get("type") == "audioSegment":
            with wave.open(event["path"], "rb") as recorded:
                assert recorded.getframerate() == 16000
                assert max(array("h", recorded.readframes(recorded.getnframes()))) > 1000
            return
        time.sleep(0.02)
    raise RuntimeError("Не получен фрагмент тестового сигнала")


def capture(lib, directory, pid):
    for _ in range(100):
        if any(item["pid"] == pid for item in read_json(lib.ld_list_processes_json)):
            break
        time.sleep(0.02)
    settings = dict(captureMode="audio", audioSource="process", processId=pid,
                    captureDirectory=directory)
    result = lib.ld_start(json.dumps(settings, ensure_ascii=False).encode())
    assert result == 0, result
    try:
        assert lib.ld_set_process_volume(pid, ctypes.c_float(0.8)) == 0
        assert lib.ld_restore_process_volumes() == 0
        wait_for_segment(lib)
    finally:
        lib.ld_stop()


def test_audio(lib, sink, directory):
    os.environ["PULSE_SINK"] = sink
    source = Path(directory) / "сигнал.wav"
    decoded = Path(directory) / "mono.wav"
    tone(source)
    assert lib.ld_decode_audio(bytes(source), bytes(decoded)) == 4000
    with subprocess.Popen(["paplay", "--device", sink, source]) as player:
        capture(lib, directory, player.pid)
    assert lib.ld_play_wave(bytes(decoded)) == 0


if __name__ == "__main__":
    name = f"loredub_test_{os.getpid()}"
    module = pulse("load-module", "module-null-sink", f"sink_name={name}")
    try:
        with tempfile.TemporaryDirectory() as work:
            test_audio(ctypes.CDLL(sys.argv[1]), name, work)
    finally:
        pulse("unload-module", module)
