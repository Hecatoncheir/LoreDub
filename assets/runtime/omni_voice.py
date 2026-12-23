# SPDX-License-Identifier: MIT
"""Обучение и синтез OmniVoice в отдельном процессе со своей версией Transformers."""

import json
import os
import pathlib
import sys

import numpy as np


def configure():
    # Встроенный Python под Windows игнорирует PYTHONPATH.
    root = pathlib.Path(sys.executable).resolve().parent
    if root.name == "bin":
        root = root.parent
    sys.path.insert(0, str(root.parent / "omni"))
    os.environ["HF_HUB_OFFLINE"] = "1"
    os.environ["HF_HUB_DISABLE_PROGRESS_BARS"] = "1"
    os.environ["TOKENIZERS_PARALLELISM"] = "false"


def load_model(weights, threads):
    import torch
    from omnivoice import OmniVoice
    from peft import LoraConfig, get_peft_model

    torch.set_num_threads(max(1, int(threads)))
    model = OmniVoice.from_pretrained(
        weights, device_map="cpu", dtype=torch.float32, attn_implementation="sdpa",
        local_files_only=True,
    )
    model.llm.config.use_cache = False
    config = LoraConfig(
        r=8, lora_alpha=16, lora_dropout=0.05, bias="none",
        target_modules=r"llm\.layers\.\d+\.self_attn\.(q_proj|k_proj|v_proj|o_proj)",
    )
    return get_peft_model(model, config)


def load_adapter(model, source):
    import torch
    from peft import get_peft_model_state_dict, set_peft_model_state_dict
    from safetensors.torch import load_file

    weights = load_file(str(source))
    expected = get_peft_model_state_dict(model, save_embedding_layers=False)
    if weights.keys() != expected.keys():
        raise ValueError("Этот адаптер несовместим с OmniVoice в LoreDub")
    for key, tensor in weights.items():
        if tensor.shape != expected[key].shape or not torch.isfinite(tensor).all():
            raise ValueError("Повреждены веса адаптера OmniVoice")
    set_peft_model_state_dict(model, weights)


def sample(model, clip, text):
    import math

    import soundfile
    import torch
    from scipy.signal import resample_poly

    info = soundfile.info(clip)
    if not 1 <= info.duration <= 30 or not text.strip():
        raise ValueError("Нужны запись от 1 до 30 секунд и её точная расшифровка")
    wave, rate = soundfile.read(clip, dtype="float32", always_2d=True)
    divisor = math.gcd(rate, model.sampling_rate)
    mono = resample_poly(wave.mean(axis=1), model.sampling_rate // divisor, rate // divisor)
    if not np.isfinite(mono).all() or np.max(np.abs(mono)) < 0.001:
        raise ValueError("Пустая или повреждённая запись")
    with torch.no_grad():
        codes = model.audio_tokenizer.encode(torch.from_numpy(mono.copy())[None, None]).audio_codes
    return {"label": {"text": text.strip(), "language_id": "en"}, "audio_tokens": codes[0]}


def train(model, clip, text, output, steps):
    import torch
    from omnivoice.data.collator import PaddingDataCollator
    from omnivoice.data.processor import OmniVoiceSampleProcessor
    from peft import get_peft_model_state_dict
    from safetensors.torch import save_file

    item = sample(model, clip, text)
    processor = OmniVoiceSampleProcessor(
        model.text_tokenizer, model.config.num_audio_codebook, model.config.audio_mask_id,
        prompt_ratio_range=(0, 0.15), mask_ratio_range=(0.2, 1.0), drop_cond_ratio=0,
        language_ratio=0.8, use_pinyin_ratio=0, instruct_ratio=0, only_instruct_ratio=0,
    )
    batch = PaddingDataCollator(processor, 2048)
    model.train()
    params = [p for p in model.parameters() if p.requires_grad]
    optimizer = torch.optim.AdamW(params, lr=1e-4)
    for step in range(steps):
        optimizer.zero_grad(set_to_none=True)
        loss = model(**batch([processor(item)])).loss
        loss.backward()
        torch.nn.utils.clip_grad_norm_(params, 1.0, error_if_nonfinite=True)
        optimizer.step()
        print(f"{step + 1}/{steps}", flush=True)
    state = get_peft_model_state_dict(model, save_embedding_layers=False)
    save_file({key: value.detach().contiguous() for key, value in state.items()}, output)


def serve(model, replies):
    import soundfile
    from omnivoice import OmniVoiceGenerationConfig

    model.eval()
    config = OmniVoiceGenerationConfig(num_step=16, denoise=False, postprocess_output=False)
    loaded = None
    for line in sys.stdin:
        try:
            request = json.loads(line)
            adapter = pathlib.Path(request["adapter"])
            identity = (adapter, adapter.stat().st_mtime_ns)
            if identity != loaded:
                load_adapter(model, adapter)
                loaded = identity
            wave = model.generate(text=request["text"], language="ru", generation_config=config)[0]
            if not np.isfinite(wave).all() or np.max(np.abs(wave)) < 0.001:
                raise ValueError("OmniVoice вернула пустую запись")
            soundfile.write(request["path"], wave.reshape(-1), model.sampling_rate, subtype="PCM_16")
            result = {"ok": True}
        except Exception as error:
            result = {"error": str(error)}
        print(json.dumps(result), file=replies, flush=True)


def main():
    configure()
    mode, weights, threads, *args = sys.argv[1:]
    replies = sys.stdout
    if mode == "serve":
        sys.stdout = sys.stderr
    model = load_model(weights, threads)
    if mode == "serve":
        serve(model, replies)
    elif mode == "check":
        load_adapter(model, args[0])
    elif mode == "train":
        clip, output, steps = args
        train(model, clip, sys.stdin.read(), output, int(steps))


if __name__ == "__main__":
    main()
