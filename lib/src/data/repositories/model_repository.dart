// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:path/path.dart' as path;

import '../../domain/download_control.dart';
import '../../domain/model_package.dart';
import '../../domain/model_selection.dart';
import '../../domain/session_config.dart';
import '../services/model_catalog.dart';
import '../services/model_storage_service.dart';

class ModelRepository {
  ModelRepository(this._storage);

  final ModelStorageService _storage;

  Future<List<ModelInstallState>> loadStates() async => Future.wait(
    modelCatalog.map(
      (model) async => ModelInstallState(
        model: model,
        installed: await _storage.isInstalled(model),
      ),
    ),
  );

  Future<DownloadOutcome> install(
    ModelPackage model, {
    required DownloadProgress onProgress,
    String proxyUrl = '',
    DownloadControl? control,
  }) => _storage.install(
    model,
    onProgress: onProgress,
    proxyUrl: proxyUrl,
    control: control,
  );

  Future<void> remove(ModelPackage model) => _storage.remove(model);

  Future<String?> omniVoiceDirectory(ModelSelection selection) async {
    final omni = selection.omniVoice;
    if (omni == null || !omni.installed || selection.settings.targetLanguage != 'ru') return null;
    return directoryFor(omni.model);
  }

  Future<String> directoryFor(ModelPackage model) async =>
      (await _storage.modelDirectory(model)).path;

  Future<String> rootDirectory() async => (await _storage.rootDirectory()).path;
  Future<void> openRootDirectory() => _storage.openRootDirectory();
}

/// Пути для эфира, чтения с экрана и предпрослушивания голоса.
/// Распознавание нужно только в эфире, переводчик зависит от пары языков.
extension SpeechModelPaths on ModelRepository {
  Future<ModelPaths> speechPaths(
    ModelSelection selection, {
    required bool useConverter,
    ModelPackage? recognition,
    ModelPackage? marian,
    bool gigaChat = false,
  }) async {
    final speech = selection.speechPackage!;
    final file = recognition == null ? null : await _modelFile(recognition);
    final gigaAm = recognition?.isGigaAm ?? false;
    return ModelPaths(
      whisper: gigaAm ? null : file,
      gigaAm: gigaAm ? file : null,
      gigaChat: gigaChat,
      translation: marian == null ? null : await directoryFor(marian),
      speech: await _modelFile(speech),
      omniVoice: await omniVoiceDirectory(selection),
      converter: useConverter ? await directoryFor(selection.voiceConverter!.model) : null,
    );
  }

  Future<String> _modelFile(ModelPackage model) async =>
      path.join(await directoryFor(model), model.primaryFileName);
}
