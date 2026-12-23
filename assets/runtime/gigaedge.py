# SPDX-License-Identifier: MIT
"""Русский синтез GigaEdge и сопоставление записанных персонажей через WeSpeaker."""

import os
import pathlib
import struct
import subprocess
import sys

import numpy as np

from audio import read_clip
from onnx_speech import speech_session

SPEAKER_MODEL = "voxceleb_resnet34_LM.onnx"
RATE = 24000
MAX_SAMPLES = 180 * RATE


def runtime_root():
    if os.environ.get("LOREDUB_RUNTIME"):
        return pathlib.Path(os.environ["LOREDUB_RUNTIME"])
    root = pathlib.Path(sys.executable).resolve().parent
    if root.name == "bin":
        root = root.parent
    return root.parent


def read_samples(stream):
    blocks = []
    remaining = MAX_SAMPLES
    while True:
        header = stream.read(4)
        if len(header) != 4:
            raise RuntimeError("GigaEdge завершился до конца реплики")
        count = struct.unpack("<I", header)[0]
        if count == 0:
            break
        if count > remaining:
            raise RuntimeError("Слишком длинная реплика GigaEdge")
        block = stream.read(count * 4)
        if len(block) != count * 4:
            raise RuntimeError("Неполная запись GigaEdge")
        blocks.append(np.frombuffer(block, dtype="<f4"))
        remaining -= count
    if not blocks:
        raise RuntimeError("GigaEdge вернул пустую запись")
    return np.concatenate(blocks)


def cuda_library():
    """В одном каталоге с библиотекой лежат её поставщики CUDA и cuDNN."""
    import onnxruntime

    capi = pathlib.Path(onnxruntime.__file__).parent / "capi"
    pattern = "onnxruntime.dll" if os.name == "nt" else "libonnxruntime.so.*"
    if not any(capi.glob("*providers_cuda.*")):
        return None
    return next(capi.glob(pattern), None)


def edge_environment(library):
    env = os.environ.copy()
    env.pop("LOREDUB_EDGE_ORT", None)
    if library:
        env["LOREDUB_EDGE_ORT"] = str(library)
        if os.name == "nt":
            import torch

            folder = pathlib.Path(torch.__file__).parent / "lib"
            env["PATH"] = os.pathsep.join([str(folder), str(library.parent), env.get("PATH", "")])
    return env


class GigaEdgeVoice:
    speakers = ("voice_1", "voice_2")
    device = "cpu"

    def __init__(self, path, threads, device="cpu"):
        self.model = pathlib.Path(path)
        self.threads = threads
        library = cuda_library() if device == "cuda" else None
        if library and self._start(library):
            self.device = "cuda"
        elif not self._start(None):
            raise RuntimeError("Не удалось загрузить GigaEdge TTS")

    def _start(self, library):
        name = "loredub_edge.exe" if os.name == "nt" else "loredub_edge"
        executable = runtime_root() / "gigaedge" / name
        self.process = subprocess.Popen(
            [str(executable), str(self.threads)],
            cwd=self.model.parent,
            env=edge_environment(library),
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        )
        if self.process.stdout.readline() == b"ready\n":
            return True
        self.close()
        return False

    def close(self):
        self.process.stdin.close()
        try:
            self.process.wait(timeout=2)
        except subprocess.TimeoutExpired:
            self.process.kill()
            self.process.wait()
        self.process.stdout.close()

    def apply_tts(self, text, speaker, sample_rate, **_):
        import torch

        from tone_converter import resample

        voice = speaker if speaker in self.speakers else self.speakers[0]
        line = " ".join(text.split())
        self.process.stdin.write(f"{voice} {line}\n".encode())
        self.process.stdin.flush()
        samples = read_samples(self.process.stdout)
        return torch.from_numpy(resample(samples, RATE, sample_rate))


def confident_match(scores):
    """Близкие кандидаты или слабое совпадение оставляем без подмены тембра."""
    best = sorted(((s, i) for s, i in scores if np.isfinite(s)), reverse=True)[:2]
    if not best or best[0][0] < 0.55:
        return None
    if len(best) == 2 and best[0][0] - best[1][0] < 0.08:
        return None
    return best[0][1]


def character_clips(path, cast):
    if not path:
        return
    folder = pathlib.Path(path).parent / "characters"
    for index in range(len(cast)):
        identifier = cast.identifier(index)
        clip = folder / (identifier + ".wav")
        if not identifier or any(c in identifier for c in "/\\:\0") or clip.is_symlink():
            continue
        samples, rate = read_clip(str(clip))
        if samples is not None and len(samples) >= rate:
            yield index, samples, rate


class WeSpeaker:
    """Отпечатки WeSpeaker не подменяют векторы OpenVoice из карточек."""

    def __init__(self, voice, path, cast, device="cpu"):
        self.references = {}
        for index, samples, rate in character_clips(path, cast):
            if not self.references:
                self._load(voice, device)
            self.references[index] = self.embed(samples, rate)

    def _load(self, voice, device):
        # В поставке torchaudio лежит рядом с OmniVoice. Не меняем версию Transformers.
        sys.path.append(str(runtime_root() / "omni"))
        try:
            from torchaudio.compliance import kaldi
        finally:
            sys.path.pop()
        self.fbank = kaldi.fbank
        self.session, self.device = speech_session(voice.model, min(voice.threads, 2), device)

    def embed(self, samples, rate):
        import torch

        from tone_converter import resample

        signal = resample(samples[:rate * 12], rate, 16000)
        features = self.fbank(
            torch.from_numpy(signal)[None] * 32768,
            num_mel_bins=80, sample_frequency=16000, window_type="hamming",
        )
        centered = (features - features.mean(0))[None].numpy()
        vector = self.session.run(None, {"feats": centered})[0].reshape(-1)
        return vector / max(np.linalg.norm(vector), 1e-8)

    def identify(self, samples, rate):
        if not self.references or len(samples) < rate:
            return None
        vector = self.embed(samples, rate)
        return confident_match((float(ref @ vector), i) for i, ref in self.references.items())
