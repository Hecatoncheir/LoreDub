# SPDX-License-Identifier: MIT

import importlib.util
import json
import sys
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "assets" / "runtime"))

import giga_chat

HAS_NUMPY = importlib.util.find_spec("numpy") is not None
if HAS_NUMPY:
    import numpy as np

    import gigaam
    import inference_worker
    import omni_client
    from audio import write_wave
    from dubbing_text import Glossary
    from voices import CharacterCast


class GigaChatTest(unittest.TestCase):
    def setUp(self):
        factory = patch("giga_chat.http.client.HTTPConnection")
        self.connect = factory.start()
        self.addCleanup(factory.stop)
        self.client = self.connect.return_value
        self.response = self.client.getresponse.return_value
        self.response.status = 200
        self.response.read.return_value = json.dumps({"message": {"content": " Открой дверь. "}})
        self.model = giga_chat.GigaChat("local")

    def test_local_request(self):
        self.assertEqual(self.model.translate("Open the door."), "Открой дверь.")
        self.connect.assert_called_once_with("127.0.0.1", 11434, timeout=60)
        method, path, body, _ = self.client.request.call_args.args
        self.assertEqual((method, path), ("POST", "/api/chat"))
        payload = json.loads(body)
        self.assertEqual(payload["messages"][-1], {"role": "user", "content": "Open the door."})
        self.assertFalse(payload["stream"])
        self.client.close.assert_called_once()

    def test_bad_reply(self):
        for bad in [{}, [], {"message": {"content": " "}}, {"done_reason": "length"}]:
            self.response.read.return_value = json.dumps(bad)
            with self.assertRaises(RuntimeError):
                self.model.translate("Hello")

    def test_unavailable(self):
        self.response.status = 404
        with self.assertRaisesRegex(RuntimeError, "ollama pull local"):
            self.model.translate("Hello")
        self.client.request.side_effect = ConnectionRefusedError()
        with self.assertRaisesRegex(RuntimeError, "Marian"):
            self.model.translate("Hello")

    @unittest.skipUnless(HAS_NUMPY, "numpy")
    def test_translation_keeps_its_cache(self):
        models = SimpleNamespace(translator=self.model, tokenizer=None)
        translator = inference_worker.Translation(models, "", Glossary())
        self.client.reset_mock()
        for _ in range(2):
            self.assertEqual(translator.line("Open the door."), "Открой дверь.")
        self.client.request.assert_called_once()


@unittest.skipUnless(HAS_NUMPY, "numpy")
class ExtraModelsTest(unittest.TestCase):
    def test_ctc(self):
        vocab = {0: "<blk>", 1: "▁f", 2: "o", 3: "▁bar"}
        self.assertEqual(gigaam.decode([1, 1, 2, 0, 2, 3, 3, 0], vocab), "foo bar")
        self.assertEqual(gigaam.decode([0, 0], vocab), "")

    def test_short_clip(self):
        mel = gigaam.features(np.zeros(50, dtype=np.float32))
        self.assertEqual(mel.shape, (1, 64, 99))
        self.assertTrue(np.isfinite(mel).all())

    def test_lora_only_for_known_speaker_with_adapter(self):
        with tempfile.TemporaryDirectory() as work:
            cast = Path(work) / "characters.json"
            cast.write_text(json.dumps({"characters": [
                {"id": "test", "vector": [1], "lora": True},
                {"id": "old", "vector": [2]},
            ]}))
            session = inference_worker.Session.__new__(inference_worker.Session)
            session.args = SimpleNamespace(characters=cast, revoice=True, omni_model="weights")
            session.casting = SimpleNamespace(cast=CharacterCast(cast))
            self.assertIsNone(session._character_adapter("character", 0))
            file = omni_client.adapter_path(cast, "test")
            file.parent.mkdir()
            file.touch()
            self.assertEqual(session._character_adapter("character", 0), file)
            self.assertIsNone(session._character_adapter("character", 1))
            self.assertIsNone(session._character_adapter("voice", 0))
            session.args.revoice = False
            self.assertIsNone(session._character_adapter("character", 0))

    def test_returns_preview_as_mono(self):
        with tempfile.TemporaryDirectory() as work, patch("omni_client.subprocess.Popen") as start:
            output = Path(work) / "пример.wav"
            write_wave(output, np.zeros(480, dtype=np.float32), 24000)
            start.return_value.stdout.readline.return_value = '{"ok":true}'
            client = omni_client.OmniClient("weights", 2)
            adapter = Path(work) / "voice.safetensors"
            adapter.touch()
            signal, rate = client.synthesize("Привет", adapter, output)
            client.synthesize("Привет", adapter, output)
            self.assertEqual(start.return_value.stdin.write.call_count, 1)
            adapter.write_bytes(b"new")
            client.synthesize("Привет", adapter, output)
            self.assertEqual(start.return_value.stdin.write.call_count, 2)
            self.assertEqual((len(signal), rate), (480, 24000))
