# Copyright (c) 2026 LoreDub contributors.
# SPDX-License-Identifier: MIT

"""Where a voice runs.

Both voices are onnxruntime sessions, and the one rule they must not answer
differently is which device they are opened on: the card is reached through
onnxruntime-gpu, which the CUDA runtime installs beside torch and which finds
its CUDA and cuDNN libraries in the torch the worker imports first. The
processor's build of onnxruntime offers no such provider, and the voice stays
where it is.
"""


def providers_for(device):
    """Where to read, best first."""
    import onnxruntime

    if device == "cuda" and "CUDAExecutionProvider" in onnxruntime.get_available_providers():
        return ["CUDAExecutionProvider", "CPUExecutionProvider"]
    return ["CPUExecutionProvider"]


def session_options(threads):
    """Между репликами освобождаем ядра процессора для игры."""
    import onnxruntime

    options = onnxruntime.SessionOptions()
    options.intra_op_num_threads = max(1, threads)
    for pool in ("intra_op", "inter_op"):
        options.add_session_config_entry(f"session.{pool}.allow_spinning", "0")
    return options


def speech_session(path, threads, device):
    """Фактический исполнитель после возможного отката ONNX Runtime на CPU."""
    import onnxruntime

    options = session_options(threads)
    providers = providers_for(device)
    try:
        session = onnxruntime.InferenceSession(str(path), options, providers=providers)
    except (RuntimeError, ValueError, OSError):
        if "CUDAExecutionProvider" not in providers:
            raise
        session = onnxruntime.InferenceSession(str(path), options, providers=["CPUExecutionProvider"])
    active = "cuda" if "CUDAExecutionProvider" in session.get_providers() else "cpu"
    return session, active
