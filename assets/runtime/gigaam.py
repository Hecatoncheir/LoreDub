# Copyright (c) 2026 LoreDub contributors.
# SPDX-License-Identifier: MIT

"""GigaAM-v4 CTC, распознавание русских и английских фраз на процессоре."""

from itertools import groupby
from pathlib import Path

import numpy as np

from audio import read_clip


def mel_filters():
    # Параметры FeatureExtractor из конфигурации ai-sage/GigaAM-v4, ветка ctc.
    mel = np.linspace(0, 2595 * np.log10(1 + 8000 / 700), 66)
    hz = 700 * (10 ** (mel / 2595) - 1)
    bins = np.linspace(0, 8000, 161)[:, None]
    rising = (bins - hz[:-2]) / (hz[1:-1] - hz[:-2])
    falling = (hz[2:] - bins) / (hz[2:] - hz[1:-1])
    return np.maximum(0, np.minimum(rising, falling)).astype(np.float32)


_FILTERS = mel_filters()
_WINDOW = np.hanning(321)[:-1].astype(np.float32)


def features(samples):
    # Окно Ханна 20 мс с шагом 10 мс, без центрирования.
    if len(samples) < 16000:
        samples = np.pad(samples, (0, 16000 - len(samples)))
    frames = np.lib.stride_tricks.sliding_window_view(samples, 320)[::160]
    power = np.abs(np.fft.rfft(frames * _WINDOW)) ** 2
    mel = (power @ _FILTERS).clip(1e-9, 1e9)
    return np.ascontiguousarray(np.log(mel).T[None], dtype=np.float32)


def decode(tokens, vocabulary):
    # Пустой символ разделяет два одинаковых звука в соседних кадрах.
    pieces = (vocabulary[token] for token, _ in groupby(tokens))
    return "".join(piece for piece in pieces if piece != "<blk>").replace("▁", " ").strip()


class GigaAM:
    def __init__(self, path, threads):
        import onnxruntime

        vocab = Path(path).with_name("v4_ctc_e2e_vocab.txt")
        self.vocabulary = {}
        for line in vocab.read_text(encoding="utf-8").splitlines():
            piece, index = line.rsplit(" ", 1)
            self.vocabulary[int(index)] = piece
        options = onnxruntime.SessionOptions()
        options.intra_op_num_threads = max(1, threads)
        self.model = onnxruntime.InferenceSession(
            str(path), options, providers=["CPUExecutionProvider"]
        )

    def recognize(self, path):
        samples, rate = read_clip(path)
        if samples is None or rate != 16000:
            raise ValueError("GigaAM-v4 ожидает файл WAV PCM 16 бит, 16 кГц")
        signal = features(samples)
        scores, lengths = self.model.run(
            ["e2e_log_probs", "encoded_lengths"],
            {"features": signal, "feature_lengths": np.array([signal.shape[-1]], dtype=np.int64)},
        )
        return decode(scores[0, : lengths[0]].argmax(axis=-1), self.vocabulary)
