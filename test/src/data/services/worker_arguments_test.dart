// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/services/model_catalog.dart';
import 'package:lore_dub/src/data/services/worker_arguments.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/compute_device.dart';
import 'package:lore_dub/src/domain/session_config.dart';
import 'package:path/path.dart' as path;

void main() {
  const base = WorkerPlan(
    threads: 6,
    pythonExecutable: 'python.exe',
    runtimeDirectory: 'runtime',
    speaker: 'aidar',
    speed: 1.2,
  );

  List<String> of(WorkerPlan plan, {WorkerLoad load = WorkerLoad.full}) =>
      workerArguments(plan, script: 'worker.py', work: 'work', load: load);

  /// The value written after [flag], or null when the flag is not there.
  String? valueOf(List<String> arguments, String flag) {
    final at = arguments.indexOf(flag);
    return at < 0 ? null : arguments[at + 1];
  }

  test('GigaAM можно запустить на CUDA отдельно от остальных моделей', () {
    final args = of(
      const WorkerPlan(
        threads: 2,
        pythonExecutable: '',
        runtimeDirectory: 'runtime',
        speaker: '',
        speed: 1,
        models: ModelPaths(gigaAm: 'ctc.onnx'),
        backends: StageBackends(recognition: ComputeBackend.cuda),
      ),
    );
    expect(valueOf(args, '--recognition-device'), 'cuda');
    expect(valueOf(args, '--extra-packages'), path.join('runtime', 'torch-cuda'));
    expect(cudaLibraryPath([], const {}), isEmpty);
    final paths = cudaLibraryPath(args, const {
      'LD_LIBRARY_PATH': 'system',
    })['LD_LIBRARY_PATH']!.split(':');
    expect(paths, contains(path.join('runtime', 'torch-cuda', 'nvidia', 'cudnn', 'lib')));
    expect(paths.last, 'system');
  });

  test('передаёт синтезатору GigaEdge оба голоса, запись персонажей и OpenVoice', () {
    final speech = modelCatalog.firstWhere((model) => model.id == gigaEdgeModelId);
    final file = path.join('голос', speech.primaryFileName);
    final plan = WorkerPlan(
      threads: 2,
      pythonExecutable: '',
      runtimeDirectory: '',
      models: ModelPaths(speech: file, converter: 'openvoice'),
      speaker: speech.speaker!,
      speed: 1,
      followSpeaker: true,
      revoice: true,
      maleVoices: speech.voicesOf(VoiceGender.male),
      femaleVoices: speech.voicesOf(VoiceGender.female),
      characters: 'characters.json',
    );
    final arguments = of(plan);
    expect(valueOf(arguments, '--tts-model'), file);
    expect(valueOf(arguments, '--male-voices'), 'voice_2');
    expect(valueOf(arguments, '--female-voices'), 'voice_1');
    expect(valueOf(arguments, '--voice-converter'), 'openvoice');
    expect(valueOf(arguments, '--characters'), 'characters.json');
    expect(arguments, containsAll(['--follow-speaker', '--revoice']));
  });

  test('локальная Ollama заменяет Marian независимо от модели распознавания', () {
    final arguments = of(
      const WorkerPlan(
        threads: 2,
        pythonExecutable: '',
        runtimeDirectory: '',
        models: ModelPaths(
          gigaChat: true,
          gigaAm: 'ctc.onnx',
          omniVoice: 'omni',
          translation: 'old',
        ),
      ).copyWith(glossary: 'glossary.json'),
    );
    expect(valueOf(arguments, '--ollama-model'), contains('GigaChat3.1'));
    expect(arguments, isNot(contains('--translation-model')));
    expect(valueOf(arguments, '--gigaam-model'), 'ctc.onnx');
    expect(valueOf(arguments, '--omni-model'), 'omni');
  });

  test('starts the script unbuffered, with the threads, the pace and the voice', () {
    final arguments = of(base);

    expect(arguments.take(2), ['-u', 'worker.py']);
    expect(valueOf(arguments, '--threads'), '6');
    expect(valueOf(arguments, '--speed'), '1.200');
    expect(valueOf(arguments, '--speaker'), 'aidar');
    expect(valueOf(arguments, '--work-directory'), 'work');
    expect(arguments, isNot(contains('--translation-model')), reason: 'none was named');
  });

  test('hands the glossary over without the converter', () {
    // It was once written among the converter's arguments, and a session
    // without the original voice started with no glossary at all.
    final arguments = of(
      const WorkerPlan(
        threads: 2,
        pythonExecutable: 'python.exe',
        runtimeDirectory: 'runtime',
        glossary: 'glossary.session.json',
      ),
    );

    expect(valueOf(arguments, '--glossary'), 'glossary.session.json');
    expect(arguments, isNot(contains('--voice-converter')));
  });

  test('names the bank, the cast and the cut only beside a converter', () {
    const plan = WorkerPlan(
      threads: 2,
      pythonExecutable: 'python.exe',
      runtimeDirectory: 'runtime',
      revoice: true,
      voiceBank: 'bank.json',
      characters: 'characters.json',
      asHeard: {'guard', 'smith'},
    );
    expect(of(plan), isNot(contains('--voice-bank')), reason: 'nothing to hear them with');

    final arguments = of(
      WorkerPlan(
        threads: plan.threads,
        pythonExecutable: plan.pythonExecutable,
        runtimeDirectory: plan.runtimeDirectory,
        models: const ModelPaths(converter: 'converter'),
        revoice: true,
        voiceBank: plan.voiceBank,
        characters: plan.characters,
        asHeard: plan.asHeard,
      ),
    );
    expect(valueOf(arguments, '--voice-converter'), 'converter');
    expect(arguments, contains('--revoice'));
    expect(valueOf(arguments, '--voice-bank'), 'bank.json');
    expect(valueOf(arguments, '--characters'), 'characters.json');
    expect(valueOf(arguments, '--as-heard')?.split(','), unorderedEquals(['guard', 'smith']));
  });

  test('brings in the CUDA torch once any stage asks for the card', () {
    expect(of(base), isNot(contains('--extra-packages')));

    final arguments = of(
      const WorkerPlan(
        threads: 2,
        pythonExecutable: 'python.exe',
        runtimeDirectory: 'runtime',
        models: ModelPaths(speech: 'model.onnx'),
        backends: StageBackends(speech: ComputeBackend.cuda),
      ),
    );
    expect(valueOf(arguments, '--speech-device'), 'cuda');
    expect(valueOf(arguments, '--device'), 'cpu', reason: 'the translator stays where it was put');
    expect(valueOf(arguments, '--extra-packages'), path.join('runtime', 'torch-cuda'));
  });

  test('asks for the converter alone, or the voice alone, where that is all a session wants', () {
    expect(of(base, load: WorkerLoad.embedOnly), contains('--embed-only'));
    expect(of(base, load: WorkerLoad.speechOnly), contains('--speech-only'));
    expect(of(base), isNot(anyOf(contains('--embed-only'), contains('--speech-only'))));
  });
}
