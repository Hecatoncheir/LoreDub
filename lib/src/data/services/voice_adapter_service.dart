// SPDX-License-Identifier: MIT

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;

import '../../domain/failure.dart';
import 'runtime_paths.dart';

/// Проверяет и обучает адаптер во временном каталоге рядом с его итоговым файлом.
class VoiceAdapterService {
  VoiceAdapterService({Future<Process> Function(List<String>)? start}) : _start = start ?? _launch;

  final Future<Process> Function(List<String>) _start;

  static Future<Process> _launch(List<String> args) => Process.start(
    bundledPythonExecutablePath(),
    args,
    environment: const {'PYTHONIOENCODING': 'utf-8'},
  );

  Process? _process;
  bool _cancelled = false;

  void cancel() {
    _cancelled = true;
    _process?.kill();
  }

  Future<void> prepare({
    required String weights,
    required String target,
    required int threads,
    required String? clip,
    required String? importFrom,
    required String transcript,
    required void Function(String) progress,
  }) async {
    if (importFrom == null && (clip == null || transcript.trim().isEmpty)) {
      throw const LoreDubFailure(FailureCode.audioNotDecoded);
    }
    _cancelled = false;
    final folder = await File(target).parent.createTemp('lora-');
    try {
      final script = File(path.join(folder.path, 'omni_voice.py'));
      await script.writeAsString(await rootBundle.loadString('assets/runtime/omni_voice.py'));
      final output = path.join(folder.path, 'adapter.safetensors');
      if (importFrom != null) await File(importFrom).copy(output);
      final args = [
        '-u',
        script.path,
        importFrom == null ? 'train' : 'check',
        weights,
        '$threads',
        if (importFrom == null) clip!,
        output,
        if (importFrom == null) '24',
      ];
      if (!_cancelled) await _run(args, transcript, progress);
      if (_cancelled) throw const LoreDubFailure(FailureCode.pipelineStopped);
      await File(output).rename(target);
    } finally {
      _process = null;
      await folder.delete(recursive: true);
    }
  }

  Future<void> _run(List<String> args, String text, void Function(String) progress) async {
    final process = await _start(args);
    _process = process;
    if (_cancelled) process.kill();
    final errors = process.stderr.transform(const Utf8Decoder(allowMalformed: true)).join();
    process.stdin.add(utf8.encode(text));
    await process.stdin.close();
    await process.stdout.transform(utf8.decoder).transform(const LineSplitter()).forEach(progress);
    final code = await process.exitCode;
    final message = (await errors).trim();
    if (code != 0 && !_cancelled) {
      throw LoreDubFailure(FailureCode.workerFailed, detail: message.split('\n').last);
    }
  }
}
