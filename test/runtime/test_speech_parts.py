# SPDX-License-Identifier: MIT

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "assets" / "runtime"))

import onnx_speech

HAS_NUMPY = importlib.util.find_spec("numpy") is not None
if HAS_NUMPY:
    import numpy as np

    from audio import read_wave_mono
    from speech_parts import clauses, render


class TestOnnx(unittest.TestCase):
    def test_idle_threads_sleep(self):
        opts = Mock()
        runtime = SimpleNamespace(SessionOptions=lambda: opts)
        with patch.dict(sys.modules, onnxruntime=runtime):
            self.assertIs(onnx_speech.session_options(0), opts)
        self.assertEqual(opts.intra_op_num_threads, 1)
        for pool in ("intra_op", "inter_op"):
            opts.add_session_config_entry.assert_any_call(f"session.{pool}.allow_spinning", "0")


@unittest.skipUnless(HAS_NUMPY, "numpy")
class TestParts(unittest.TestCase):
    def test_split_without_losing_words(self):
        text = "Скорее, нам пора. Ты слышишь, как сюда приближаются шаги?"
        self.assertEqual(clauses("Сюда!"), ["Сюда!"])
        self.assertEqual(clauses(text)[0], "Скорее, нам пора.")
        long_line = " ".join(["ещё"] * 31)
        self.assertEqual(" ".join(clauses(long_line)), long_line)
        self.assertEqual(len(clauses(long_line)), 3)

    def test_first_part_ready_before_next_and_replay_matches(self):
        audio = []

        def send(path):
            audio.append(read_wave_mono(path)[0])
            Path(path).unlink()

        def synthesize(index):
            self.assertEqual(len(audio), index)
            return np.full(800, 0.25, dtype=np.float32), 16000

        with tempfile.TemporaryDirectory() as work:
            output = render([0, 1], synthesize, Path(work) / "test.wav", send)
            self.assertEqual(len(audio), 2)
            np.testing.assert_array_equal(read_wave_mono(str(output))[0], np.concatenate(audio))
