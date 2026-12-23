// SPDX-License-Identifier: MIT

import 'dart:async';

typedef BeginSpeech = Future<void> Function();
typedef ProcessSpeech = Future<void> Function(BeginSpeech beginSpeech);

/// Распознаём одну следующую фразу, пока переводится и звучит предыдущая.
/// Дальше очередь не забегает, модель синтеза и голоса остаются одни.
class SpeechPipeline {
  Future<void> _speaking = Future.value();

  Future<void> submit(ProcessSpeech process) async {
    final previous = _speaking;
    final recognized = Completer<void>();
    Future<void> beginSpeech() async {
      await previous;
      recognized.complete();
    }

    // Тишина и ошибка распознавания тоже освобождают очередь.
    _speaking = Future.wait([previous, process(beginSpeech)]).then((_) {});
    await Future.any([recognized.future, _speaking]);
  }
}
