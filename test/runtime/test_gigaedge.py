# SPDX-License-Identifier: MIT

import importlib.util
import io
import struct
import sys
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "assets" / "runtime"))

HAS_NUMPY = importlib.util.find_spec("numpy") is not None
if HAS_NUMPY:
    import gigaedge
    import numpy as np

    import inference_worker
    import onnx_speech
    import voices


@unittest.skipUnless(HAS_NUMPY, "numpy")
class EdgeTest(unittest.TestCase):
    def test_reads_all_chunks_for_just_one_line(self):
        stream = io.BytesIO(struct.pack("<IffIfII", 2, 0.25, -0.5, 1, 0.75, 0, 7))
        self.assertEqual(gigaedge.read_samples(stream).tolist(), [0.25, -0.5, 0.75])
        self.assertEqual(stream.read(), struct.pack("<I", 7))

    def test_missing_or_unbounded_audio_fails(self):
        for size in (0, 1, gigaedge.MAX_SAMPLES + 1):
            with self.assertRaises(RuntimeError):
                gigaedge.read_samples(io.BytesIO(struct.pack("<I", size)))
        with self.assertRaises(RuntimeError):
            gigaedge.read_samples(io.BytesIO(b""))

    def test_voice_package_starts_the_bundled_cpu_backend(self):
        process = Mock(stdout=io.BytesIO(b"ready\n"))
        with patch.object(gigaedge.subprocess, "Popen", return_value=process) as start:
            voice = voices.load_voice(gigaedge.SPEAKER_MODEL, 3, "cpu")
            self.assertEqual(voice.device, "cpu")
            self.assertEqual(voice.speakers, ("voice_1", "voice_2"))
            self.assertIn("gigaedge", start.call_args.args[0][0])
            voice.close()
        process.stdin.close.assert_called_once()

    def test_gpu_backend_receives_cuda_library_and_retries_with_the_cpu(self):
        gpu = Mock(stdout=io.BytesIO(b""))
        cpu = Mock(stdout=io.BytesIO(b"ready\n"))
        library = Path("cuda") / "onnxruntime" / "capi" / "library"
        with (
            patch.object(gigaedge, "cuda_library", return_value=library),
            patch.object(gigaedge.subprocess, "Popen", side_effect=[gpu, cpu]) as start,
            patch.dict(sys.modules, torch=SimpleNamespace(__file__="cuda/torch/__init__.py")),
        ):
            voice = voices.load_voice(gigaedge.SPEAKER_MODEL, 3, "cuda")
            self.assertEqual(voice.device, "cpu")
            self.assertEqual(start.call_args_list[0].kwargs["env"]["LOREDUB_EDGE_ORT"], str(library))
            self.assertNotIn("LOREDUB_EDGE_ORT", start.call_args_list[1].kwargs["env"])
            gpu.wait.assert_called_once()
            voice.close()

    def test_gpu_backend_keeps_cuda_when_startup_succeeds(self):
        process = Mock(stdout=io.BytesIO(b"ready\n"))
        with (
            patch.object(gigaedge, "cuda_library", return_value=Path("library")),
            patch.object(gigaedge.subprocess, "Popen", return_value=process) as start,
            patch.dict(sys.modules, torch=SimpleNamespace(__file__="cuda/torch/__init__.py")),
        ):
            voice = voices.load_voice(gigaedge.SPEAKER_MODEL, 3, "cuda")
            self.assertEqual(voice.device, "cuda")
            start.assert_called_once()
            voice.close()

    def test_onnx_reports_the_device_that_really_started(self):
        providers = ["CUDAExecutionProvider", "CPUExecutionProvider"]
        gpu = Mock()
        gpu.get_providers.return_value = providers
        cpu = Mock()
        cpu.get_providers.return_value = providers[1:]
        ort = Mock()
        ort.get_available_providers.return_value = providers
        ort.InferenceSession.side_effect = [gpu, RuntimeError("CUDA"), cpu, cpu]
        with patch.dict(sys.modules, onnxruntime=ort):
            self.assertEqual(onnx_speech.speech_session("model", 2, "cuda"), (gpu, "cuda"))
            self.assertEqual(onnx_speech.speech_session("model", 2, "cuda"), (cpu, "cpu"))
            self.assertEqual(onnx_speech.speech_session("model", 2, "cpu"), (cpu, "cpu"))
        self.assertEqual(ort.InferenceSession.call_args.kwargs["providers"], providers[1:])

    def test_uncertain_speaker_gets_no_card(self):
        choose = gigaedge.confident_match
        self.assertIsNone(choose([]))
        self.assertIsNone(choose([(float('nan'), 0)]))
        self.assertIsNone(choose([(0.49, 0)]))
        self.assertIsNone(choose([(0.89, 0), (0.90, 1)]))
        self.assertEqual(choose([(0.31, 0), (0.79, 1)]), 1)

    def test_imported_cards_cannot_read_clips_outside_the_library(self):
        with tempfile.TemporaryDirectory() as folder:
            cast = MockCast(["../private", "/private", "legit"])
            with patch.object(gigaedge, "read_clip", return_value=(np.ones(16000), 16000)) as read:
                clips = list(gigaedge.character_clips(Path(folder) / "characters.json", cast))
            self.assertEqual([row[0] for row in clips], [2])
            read.assert_called_once_with(str(Path(folder) / "characters" / "legit.wav"))

    def test_unmatched_line_does_not_inherit_the_last_timbre(self):
        casting = inference_worker.Casting.__new__(inference_worker.Casting)
        casting.matcher = Mock()
        casting._converter = Mock()
        casting._current_timbre = "previous"
        heard = SimpleNamespace(clip=(np.ones(16000), 16000), pitch=120, source="line")
        casting.matcher.identify.return_value = 2
        self.assertEqual(casting.identify(heard), ("character", 2, None))
        casting.matcher.identify.return_value = None
        self.assertEqual(casting.identify(heard), (None, None, None))
        self.assertIsNone(casting.timbre_for(None, None, None))
        casting._converter.embed.assert_not_called()


class MockCast(list):
    def identifier(self, index):
        return self[index]
