// SPDX-License-Identifier: MIT

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/services/speech_pipeline.dart';

void main() {
  test('пока первая фраза звучит, распознаётся только одна следующая', () async {
    final pipeline = SpeechPipeline();
    final finish = Completer<void>();
    final stages = <String>[];
    await pipeline.submit((begin) async {
      await begin();
      stages.add('голос 1');
      await finish.future;
    });
    final next = pipeline.submit((begin) async {
      stages.add('текст 2');
      await begin();
      stages.add('голос 2');
    });
    await pumpEventQueue();
    expect(stages, ['голос 1', 'текст 2']);
    finish.complete();
    await next;
    expect(stages.last, 'голос 2');
    await pipeline.submit((begin) async {});
  });
}
