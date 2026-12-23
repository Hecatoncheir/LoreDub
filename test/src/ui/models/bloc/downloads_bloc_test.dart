// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/repositories/install_repository.dart';
import 'package:lore_dub/src/data/repositories/settings_repository.dart';
import 'package:lore_dub/src/data/services/model_catalog.dart';
import 'package:lore_dub/src/data/services/settings_service.dart';
import 'package:lore_dub/src/domain/download_control.dart';
import 'package:lore_dub/src/domain/dubbing_preset.dart';
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/compute_device.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/ui/models/bloc/downloads_bloc.dart';
import 'package:lore_dub/src/ui/shell/bloc/failure_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../support/fakes/fake_model_repository.dart';
import '../../../../support/fakes/fake_runtime_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeModelRepository models;
  late DownloadsBloc downloads;
  late SettingsRepository settings;
  late InstallRepository installed;
  late FakeRuntimeRepository runtimes;
  late _Banner banner;

  /// The first package of the catalogue, which the tests fetch.
  final first = modelCatalog.first;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    models = FakeModelRepository(
      states: [for (final model in modelCatalog) ModelInstallState(model: model)],
    );
    banner = _Banner();
    runtimes = FakeRuntimeRepository();
    installed = InstallRepository(models, runtimes);
    settings = SettingsRepository(SettingsService());
    downloads = DownloadsBloc(
      models,
      runtimes,
      installed,
      settings,
      banner,
    );
    await installed.load();
    await pumpEventQueue();
  });

  tearDown(() async {
    await downloads.close();
    await settings.dispose();
  });

  ModelInstallState rowFor(String id) =>
      downloads.state.models.firstWhere((install) => install.model.id == id);

  for (final device in [ComputeDevice.cpu, ComputeDevice.gpu]) {
    test('режим ${device.name} ставит только нужные компоненты CUDA', () async {
      await installed.refreshAvailability(
        probe: const ComputeAvailability(
          adapters: [GraphicsAdapter(name: 'NVIDIA', vendor: GraphicsVendor.nvidia)],
          cudaDriver: true,
        ),
      );
      await pumpEventQueue();
      downloads.add(PresetRequested(DubbingPreset.gigaEdge, device: device));
      await pumpEventQueue();
      expect(runtimes.installs, device == ComputeDevice.cpu ? isEmpty : ['torch-cuda']);
      for (final id in DubbingPreset.gigaEdge.packages) {
        expect(rowFor(id).arriving, isTrue);
        models.finish(DownloadOutcome.completed);
        await pumpEventQueue();
      }
      expect(downloads.state.presetStatus, PresetStatus.applied);
      expect(settings.settings.computeDevice, device);
    });
  }

  for (final preset in DubbingPreset.values) {
    test('набор ${preset.name} активируется только после последней модели', () async {
      const initial = AppSettings(
        translator: Translator.gigaChat,
        computeDevice: ComputeDevice.gpu,
        startPaused: false,
        targetLanguage: 'en',
        captureRouted: false,
      );
      await settings.save(initial);
      downloads.add(PresetRequested(preset));
      await pumpEventQueue();
      for (final id in preset.packages) {
        expect(rowFor(id).arriving, isTrue);
        expect(settings.settings, initial);
        models.finish(DownloadOutcome.completed);
        await pumpEventQueue();
      }
      expect(downloads.state.presetStatus, PresetStatus.applied);
      expect(downloads.state.requestedPreset, preset);
      final applied = settings.settings;
      expect(applied.computeDevice, ComputeDevice.gpu);
      expect(applied.originalVoice, preset.followsCharacter);
      expect(applied.voiceBank, preset.followsCharacter);
      expect(applied.targetLanguage, 'ru');
      expect(applied.sourceLanguage, 'en');
      expect(applied.captureRouted, isTrue);
      expect(applied.whisperModel, preset.recognition);
      expect(applied.translator, Translator.marian);
      expect(applied.usesGigaEdge, preset == DubbingPreset.gigaEdge);
      expect(applied.originalVoice, preset.followsCharacter);
      if (preset == DubbingPreset.gigaEdge) {
        expect(
          preset.packages,
          containsAll([gigaAmModelId, gigaEdgeModelId, voiceConverterModelId]),
        );
        expect(preset.packages, isNot(contains('vosk-ru-0.9')));
      }
      expect(applied.startPaused, isFalse);
      downloads.add(PresetRequested(preset));
      await pumpEventQueue();
      expect(models.asked, preset.packages.length);
    });
  }

  test('отмена набора не меняет настройки и не запускает следующие загрузки', () async {
    final initial = settings.settings;
    downloads
      ..add(const PresetRequested(DubbingPreset.lora))
      ..add(const PresetRequested(DubbingPreset.fast));
    await pumpEventQueue();
    models.finish(DownloadOutcome.cancelled);
    await pumpEventQueue();
    expect(downloads.state.presetStatus, PresetStatus.interrupted);
    expect(models.asked, 1);
    expect(settings.settings, initial);
  });

  test('writes the progress and the end on the row it was asked for', () async {
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    models.report(0.5);
    await pumpEventQueue();
    expect(rowFor(first.id).progress, 0.5);

    models.finish(DownloadOutcome.completed);
    await pumpEventQueue();

    expect(rowFor(first.id).installed, isTrue);
    expect(rowFor(first.id).progress, isNull);
  });

  test('still writes on the right row when the list was reread mid-flight', () async {
    // What rereading what is on disk does: a whole new list of rows. The
    // download was addressed by the index of the row it started on, so
    // after this it wrote its ticks and its outcome on whatever stood
    // there -- which, with the catalogue reordered, is another package.
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    models.states = models.states.reversed.toList();
    await installed.load();
    await pumpEventQueue();
    models.report(0.5);
    await pumpEventQueue();

    expect(rowFor(first.id).progress, 0.5, reason: 'the one being fetched');
    for (final other in downloads.state.models.where((row) => row.model.id != first.id)) {
      expect(other.progress, isNull, reason: '${other.model.id} was not asked for');
    }

    models.finish(DownloadOutcome.completed);
    await pumpEventQueue();

    expect(rowFor(first.id).installed, isTrue);
  });

  test('a pause keeps the bar where it stopped and a cancel clears it', () async {
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();
    models.report(0.4);
    await pumpEventQueue();

    models.finish(DownloadOutcome.paused);
    await pumpEventQueue();
    expect(rowFor(first.id).progress, 0.4, reason: 'asking again reads as carrying on');
    expect(rowFor(first.id).paused, isTrue);

    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();
    models.finish(DownloadOutcome.cancelled);
    await pumpEventQueue();

    expect(rowFor(first.id).progress, isNull);
    expect(rowFor(first.id).paused, isFalse);
  });

  test('a second press while it is arriving is not a second download', () async {
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    expect(models.asked, 1);
    models.finish(DownloadOutcome.completed);
    await pumpEventQueue();
  });

  test('a model that lands is on disk for every screen, not only this one', () async {
    expect(
      installed.parts.models.firstWhere((row) => row.model.id == first.id).installed,
      isFalse,
    );

    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();
    models.finish(DownloadOutcome.completed);
    await pumpEventQueue();

    // What the dubbing screens and the cast screen read: they ask the
    // repository, not this bloc.
    expect(
      installed.parts.models.firstWhere((row) => row.model.id == first.id).installed,
      isTrue,
    );
  });

  test('a model thrown away is gone for every screen too', () async {
    installed.seed(
      InstalledParts(
        models: [
          for (final model in modelCatalog) ModelInstallState(model: model, installed: true),
        ],
      ),
    );
    await installed.load();
    await pumpEventQueue();

    downloads.add(ModelRemoved(rowFor(first.id)));
    await pumpEventQueue();

    expect(
      installed.parts.models.firstWhere((row) => row.model.id == first.id).installed,
      isFalse,
    );
  });

  test('pausing or cancelling what is not arriving changes nothing', () async {
    // A row staged with progress has no attempt in flight, so there is no
    // control to signal. Asking anyway must be harmless rather than throw.
    downloads
      ..add(DownloadPaused(first.id))
      ..add(DownloadCancelled(first.id));
    await pumpEventQueue();

    expect(downloads.state.isStopping(first.id), isFalse);
    expect(banner.raised, isEmpty);
  });

  test('a pause reaches the download it stops while it is still arriving', () async {
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    downloads.add(DownloadPaused(first.id));
    await pumpEventQueue();
    expect(downloads.state.isStopping(first.id), isTrue, reason: 'answered mid-download');
    expect(models.paused, isTrue);

    models.finish(DownloadOutcome.paused);
    await pumpEventQueue();
    expect(downloads.state.isStopping(first.id), isFalse);
    expect(rowFor(first.id).paused, isTrue);
  });

  test('a failure is written on the row rather than raised to the banner', () async {
    downloads.add(ModelInstallAsked(rowFor(first.id)));
    await pumpEventQueue();

    models.fail(StateError('no route to host'));
    await pumpEventQueue();

    expect(rowFor(first.id).error, isA<StateError>());
    expect(rowFor(first.id).progress, isNull);
    expect(banner.raised, isEmpty, reason: 'the row says it; the banner is for the whole app');
  });
}

class _Banner implements FailureSink {
  final raised = <Object>[];

  @override
  void report(Object? error) {
    if (error != null) raised.add(error);
  }
}
