// SPDX-License-Identifier: MIT

import 'app_settings.dart';
import 'compute_device.dart';
import 'model_package.dart';

/// Английская речь → русский перевод. Вычисления без ускорения остаются на CPU.
enum DubbingPreset {
  gigaEdge,
  fast,
  accurate,
  characters,
  lora;

  static const recommended = gigaEdge;

  bool get followsCharacter => this == characters || this == gigaEdge || this == lora;
  String get recognition => this == accurate ? 'whisper-small' : gigaAmModelId;

  List<String> get packages => [
    recognition,
    'opus-mt-tc-big-en-zle',
    if (this == gigaEdge) gigaEdgeModelId else 'vosk-ru-0.9',
    if (followsCharacter) 'openvoice-v2-converter',
    if (this == lora) omniVoiceModelId,
  ];

  AppSettings apply(AppSettings current, {ComputeDevice device = ComputeDevice.gpu}) => current
      .withTargetLanguage('ru')
      .withRecognitionModel(recognition)
      .withComputeDevice(device)
      .copyWith(
        captureRouted: true,
        sourceLanguage: 'en',
        detectSourceLanguage: false,
        translator: Translator.marian,
        russianSpeech: this == gigaEdge ? RussianSpeech.gigaEdge : RussianSpeech.vosk,
        automaticVoice: true,
        voice: '',
        originalVoice: followsCharacter,
        voiceBank: followsCharacter,
        roughRecognition: false,
        hurryWhenQueued: true,
      );
}
