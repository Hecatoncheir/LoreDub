# SPDX-License-Identifier: MIT
"""Синтез длинной реплики по смысловым паузам, с целой записью для повтора."""

import re

import numpy as np

from audio import write_wave


def clauses(text, limit=12):
    """Не дробим короткие реплики, числа, слова и инициалы."""
    words = text.split()
    if len(words) <= 6:
        return [text]
    parts = []
    while len(words) > limit:
        last = min(limit, len(words) - 3)
        end = next((i for i in range(4, last + 1) if _boundary(words[i - 1])), last)
        parts.append(" ".join(words[:end]))
        words = words[end:]
    for i in range(3, len(words) - 2):
        if _boundary(words[i - 1]):
            parts.append(" ".join(words[:i]))
            words = words[i:]
            break
    return [*parts, " ".join(words)]


def _boundary(word):
    return len(word) > 2 and re.search(r'[.!?…,;:][»”"]?$', word)


def render(parts, synthesize, output, send):
    """Пишем часть до уведомления. Проигрыватель может сразу удалить её файл."""
    buffers = []
    for index, part in enumerate(parts):
        samples, rate = synthesize(part)
        if len(parts) > 1:
            if index < len(parts) - 1:
                samples = np.pad(samples, (0, rate * 60 // 1000))
            path = output.with_name(f"{output.stem}-part-{index}.wav")
            write_wave(path, samples, rate)
            send(str(path))
        buffers.append(samples)
    write_wave(output, np.concatenate(buffers), rate)
    return output
