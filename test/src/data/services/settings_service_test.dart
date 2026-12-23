// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/data/services/settings_service.dart';
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/app_settings_json.dart';
import 'package:lore_dub/src/domain/compute_device.dart';
import 'package:lore_dub/src/domain/dubbing_preset.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/ocr_region.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads and persists OCR capture settings', () async {
    SharedPreferences.setMockInitialValues({
      'captureMode': 'ocr',
      'ocrRegionLeft': 0.1,
      'ocrRegionTop': 0.65,
      'ocrRegionRight': 0.9,
      'ocrRegionBottom': 0.95,
      'modelProxyUrl': 'http://127.0.0.1:7890',
      'audioCaptureSource': 'system',
      'pythonExecutable': r'C:\Python311\python.exe',
    });
    final service = SettingsService();

    final loaded = await service.load();

    expect(loaded.ocrRegion, const OcrRegion(left: 0.1, top: 0.65, right: 0.9, bottom: 0.95));
    expect(loaded.modelProxyUrl, 'http://127.0.0.1:7890');
    expect(loaded.audioCaptureSource, AudioCaptureSource.system);
    expect(loaded.pythonExecutable, r'C:\Python311\python.exe');

    const drawn = OcrRegion(left: 0.2, top: 0.4, right: 0.7, bottom: 0.6);
    await service.save(
      loaded.copyWith(
        ocrRegion: drawn,
        modelProxyUrl: 'http://proxy.example:8080',
        audioCaptureSource: AudioCaptureSource.process,
        pythonExecutable: 'python.exe',
      ),
    );
    final saved = await service.load();
    expect(saved.ocrRegion, drawn);
    expect(saved.modelProxyUrl, 'http://proxy.example:8080');
    expect(saved.audioCaptureSource, AudioCaptureSource.process);
    expect(saved.pythonExecutable, 'python.exe');
  });

  test('reads the band an older build stored as a full-width frame', () async {
    SharedPreferences.setMockInitialValues({'ocrRegionTop': 0.65});

    expect(
      (await SettingsService().load()).ocrRegion,
      const OcrRegion(left: 0, top: 0.65, right: 1, bottom: 1),
    );
  });

  test('repairs a stored frame that has no area', () async {
    SharedPreferences.setMockInitialValues({
      'ocrRegionLeft': 0.5,
      'ocrRegionRight': 0.5,
      'ocrRegionTop': 1.4,
    });

    final region = (await SettingsService().load()).ocrRegion;

    expect(region.width, closeTo(OcrRegion.minimumWidth, 1e-9));
    expect(region.bottom, 1);
    expect(region.height, closeTo(OcrRegion.minimumHeight, 1e-9));
  });

  test('remembers a source language chosen in advance', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    final defaults = await service.load();
    expect(defaults.detectSourceLanguage, isFalse);
    expect(defaults.effectiveSourceLanguage, 'en');

    await service.save(
      defaults.withRecognitionModel('whisper-small').copyWith(sourceLanguage: 'ja'),
    );
    final saved = await service.load();

    expect(saved.detectSourceLanguage, isFalse);
    expect(saved.sourceLanguage, 'ja');
    expect(saved.effectiveSourceLanguage, 'ja');
  });

  test('keeps the chosen language while detection is on', () async {
    SharedPreferences.setMockInitialValues({
      'detectSourceLanguage': true,
      'sourceLanguage': 'de',
    });

    final loaded = await SettingsService().load();

    expect(loaded.sourceLanguage, 'de');
    expect(loaded.effectiveSourceLanguage, 'auto');
  });

  test('refuses a stored language whisper would not accept', () async {
    SharedPreferences.setMockInitialValues({'sourceLanguage': 'klingon'});

    expect((await SettingsService().load()).sourceLanguage, 'en');
  });

  test('reads the screen in English, or in the dubbing language itself', () async {
    // German text is neither translated nor voiced by anything this build
    // carries, so the screen reads English, as it would with nothing stored;
    // and so does Russian text under an English voice, which cannot read it.
    Future<String> screenOf(Map<String, Object> stored) async {
      SharedPreferences.setMockInitialValues(stored);
      return (await SettingsService().load()).screenLanguage;
    }

    expect(await screenOf({'screenLanguage': 'de'}), 'en');
    expect(await screenOf({'screenLanguage': 'ru', 'targetLanguage': 'ru'}), 'ru');
    expect(await screenOf({'screenLanguage': 'ru', 'targetLanguage': 'en'}), 'en');
  });

  test('на первом запуске рекомендуемый набор предпочитает GPU без переопределений', () async {
    SharedPreferences.setMockInitialValues({});

    final loaded = await SettingsService().load();

    expect(loaded.computeDevice, ComputeDevice.gpu);
    expect(loaded.backendOverride(ComputeStage.recognition), isNull);
    expect(loaded.backendOverride(ComputeStage.translation), isNull);
    expect(loaded.backendOverride(ComputeStage.speech), isNull);
  });

  test('remembers the device preset and the stages pinned against it', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    await service.save(
      const AppSettings()
          .withComputeDevice(ComputeDevice.gpu)
          .withBackend(ComputeStage.recognition, ComputeBackend.vulkan),
    );
    final saved = await service.load();

    expect(saved.computeDevice, ComputeDevice.gpu);
    expect(saved.backendOverride(ComputeStage.recognition), ComputeBackend.vulkan);
    expect(saved.backendOverride(ComputeStage.translation), isNull);
  });

  test('clears a pin from storage when the preset is pressed again', () async {
    SharedPreferences.setMockInitialValues({'recognitionBackend': 'cuda'});
    final service = SettingsService();

    await service.save(const AppSettings().withComputeDevice(ComputeDevice.cpu));

    expect((await service.load()).backendOverride(ComputeStage.recognition), isNull);
  });

  test('refuses a backend this build no longer offers', () async {
    SharedPreferences.setMockInitialValues({'recognitionBackend': 'metal'});

    expect((await SettingsService().load()).backendOverride(ComputeStage.recognition), isNull);
  });

  test('follows Windows for the theme until the player says otherwise', () async {
    SharedPreferences.setMockInitialValues({});

    expect((await SettingsService().load()).interfaceTheme, InterfaceTheme.system);
  });

  test('remembers a theme picked by hand, and ignores one this build lost', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    await service.save(const AppSettings(interfaceTheme: InterfaceTheme.dark));
    expect((await service.load()).interfaceTheme, InterfaceTheme.dark);

    SharedPreferences.setMockInitialValues({'interfaceTheme': 'sepia'});
    expect((await SettingsService().load()).interfaceTheme, InterfaceTheme.system);
  });

  test('follows the speaker until told otherwise', () async {
    SharedPreferences.setMockInitialValues({});

    final loaded = await SettingsService().load();

    expect(loaded.automaticVoice, isTrue);
    expect(loaded.voice, isEmpty, reason: 'the catalogue names the default');
  });

  test('remembers a voice picked by hand', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    await service.save(const AppSettings(automaticVoice: false, voice: 'eugene'));
    final saved = await service.load();

    expect(saved.automaticVoice, isFalse);
    expect(saved.voice, 'eugene');
  });

  test('чистая установка запускается с рекомендуемой связкой без загрузки моделей', () async {
    SharedPreferences.setMockInitialValues({});
    final fresh = await SettingsService().load();
    expect(fresh.whisperModel, gigaAmModelId);
    expect(fresh.targetLanguage, 'ru');
    expect(fresh.translator, Translator.marian);
    expect(fresh.usesGigaEdge, isTrue);
    expect(fresh.voiceMode, VoiceMode.original);
    expect(fresh.voiceBank, isTrue);
    expect(fresh.startPaused, isTrue);
    expect(fresh.pythonExecutable, isNotEmpty);
    expect(fresh.cpuThreads, greaterThan(0));
    expect(fresh.toJson(), DubbingPreset.gigaEdge.apply(fresh).toJson());
    expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
  });

  test('старые настройки и сделанный вручную выбор важнее рекомендации', () async {
    SharedPreferences.setMockInitialValues({
      'settings': '{"whisperModel":"whisper-small","translator":"gigaChat","startPaused":false}',
    });
    final service = SettingsService();
    final previous = await service.load();
    expect(previous.whisperModel, 'whisper-small');
    expect(previous.usesGigaChat, isTrue);
    expect(previous.usesGigaEdge, isFalse);
    expect(previous.startPaused, isFalse);
    await service.save(DubbingPreset.fast.apply(previous));
    final saved = await service.load();
    expect(saved.usesGigaAm, isTrue);
    expect(saved.usesGigaEdge, isFalse);
    expect(saved.originalVoice, isFalse);
    expect(saved.startPaused, isFalse);
  });

  test('remembers a recognition model chosen by hand', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    await service.save(const AppSettings(whisperModel: 'whisper-small'));

    expect((await service.load()).whisperModel, 'whisper-small');
  });

  test('перенос тембра включён по умолчанию, его можно выключить', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    expect((await service.load()).originalVoice, isTrue);

    await service.save((await service.load()).withVoiceMode(VoiceMode.automatic));
    final saved = await service.load();

    expect(saved.originalVoice, isFalse);
    expect(saved.voiceMode, VoiceMode.automatic);
    expect(saved.automaticVoice, isTrue, reason: 'the base voice still follows the speaker');
  });

  test('remembers the characters from the start, and where OpenVoice runs', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    final fresh = await service.load();
    expect(fresh.voiceBank, isTrue, reason: 'each character gets a voice without being asked');
    expect(fresh.backendOverride(ComputeStage.voiceConversion), isNull);

    await service.save(
      const AppSettings(voiceBank: false)
          .withBackend(ComputeStage.voiceConversion, ComputeBackend.cuda),
    );
    final saved = await service.load();

    expect(saved.voiceBank, isFalse, reason: 'a switch turned off stays off');
    expect(saved.backendOverride(ComputeStage.voiceConversion), ComputeBackend.cuda);
  });

  test('starts with the default hotkeys and remembers a removed one', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    final fresh = await service.load();
    expect(fresh.startPaused, isTrue);
    expect(fresh.togglePauseHotkey, Hotkey.defaultTogglePause);
    expect(fresh.pauseHotkey, Hotkey.defaultPause);
    expect(fresh.resumeHotkey, Hotkey.defaultResume);

    await service.save(
      fresh
          .withHotkey(HotkeyAction.pause, const Hotkey(keyCode: 0x78, label: 'F9', shift: true))
          .withHotkey(HotkeyAction.resume, null),
    );
    final saved = await service.load();

    expect(saved.togglePauseHotkey, Hotkey.defaultTogglePause);
    expect(saved.pauseHotkey?.display, 'Shift + F9');
    expect(saved.resumeHotkey, isNull, reason: 'a removed combination must not come back');
  });

  test('новая клавиша не вытесняет сочетание, назначенное до обновления', () {
    final old = appSettingsFromJson(
      {
        'resumeHotkey': Hotkey.defaultTogglePause.encode(),
      },
      dubbingLanguages: ['ru'],
      bundledPython: '',
      defaultThreads: 4,
    );
    expect(old.togglePauseHotkey, isNull);
    expect(old.resumeHotkey, Hotkey.defaultTogglePause);
  });

  test('remembers the key held to select an area, and its removal', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();
    final fresh = await service.load();
    expect(fresh.snapshotHotkey, Hotkey.defaultSnapshot);

    await service.save(
      fresh.withHotkey(HotkeyAction.snapshot, const Hotkey(keyCode: 0x7A, label: 'F11')),
    );
    expect((await service.load()).snapshotHotkey?.display, 'F11');

    await service.save(fresh.withHotkey(HotkeyAction.snapshot, null));
    expect((await service.load()).snapshotHotkey, isNull);
  });

  test('keeps the way in wired until told otherwise', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    final fresh = await service.load();
    expect(fresh.captureRouted, isTrue);

    await service.save(const AppSettings(captureRouted: false));

    final stored = await service.load();
    expect(stored.captureRouted, isFalse);
  });

  test('steps the game aside for each line, and hurries a queue', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    final fresh = await service.load();
    expect(fresh.duckWhileSpeaking, isTrue);
    expect(fresh.hurryWhenQueued, isTrue);

    await service.save(
      const AppSettings(duckWhileSpeaking: false, hurryWhenQueued: false),
    );

    final stored = await service.load();
    expect(stored.duckWhileSpeaking, isFalse);
    expect(stored.hurryWhenQueued, isFalse);
  });

  test('listens over the whole window until told to hurry', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    // Off by default: the time it saves is paid for in the phrases that were
    // already hard, so it is the player who asks for it.
    expect((await service.load()).roughRecognition, isFalse);

    await service.save(const AppSettings(roughRecognition: true));
    expect((await service.load()).roughRecognition, isTrue);
  });

  test('reads one line after another until told to overlap', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    expect((await service.load()).overlapVoices, isFalse);

    await service.save(const AppSettings(overlapVoices: true));

    expect((await service.load()).overlapVoices, isTrue);
  });

  test('keeps every setting under one preference, written once a save', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();

    await service.save(const AppSettings(ttsSpeed: 1.3, voice: 'xenia'));

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getKeys(), {'settings'});
    final read = await service.load();
    expect(read.ttsSpeed, 1.3);
    expect(read.voice, 'xenia');
  });

  test('reads the preferences an older build left, one per setting', () async {
    SharedPreferences.setMockInitialValues({
      'ttsSpeed': 1.4,
      'voiceBank': false,
      'pauseHotkey': '',
      'computeDevice': 'cpu',
    });

    final read = await SettingsService().load();

    expect(read.ttsSpeed, 1.4);
    expect(read.voiceBank, isFalse);
    expect(read.pauseHotkey, isNull, reason: 'removed on purpose, and kept removed');
    expect(read.computeDevice, ComputeDevice.cpu);
  });

  test('starts from a fresh install where what was kept cannot be read', () async {
    SharedPreferences.setMockInitialValues({'settings': 'not json', 'ttsSpeed': 1.4});

    final read = await SettingsService().load();

    expect(read.ttsSpeed, const AppSettings().ttsSpeed, reason: 'the object is what is read');
  });

  test('reads back everything it wrote', () async {
    SharedPreferences.setMockInitialValues({});
    final service = SettingsService();
    const written = AppSettings(
      captureRouted: false,
      originalVolume: 0.4,
      duckWhileSpeaking: false,
      hurryWhenQueued: false,
      roughRecognition: true,
      ttsSpeed: 0.9,
      cpuThreads: 6,
      ocrRegion: OcrRegion(left: 0.1, top: 0.6, right: 0.9, bottom: 0.95),
      modelProxyUrl: 'socks5://proxy:1080',
      audioCaptureSource: AudioCaptureSource.system,
      screenSource: ScreenSource.wholeScreen,
      pythonExecutable: r'C:\Python311\python.exe',
      detectSourceLanguage: false,
      sourceLanguage: 'ja',
      screenLanguage: 'ru',
      interfaceLanguage: 'en',
      interfaceScale: 1.25,
      interfaceTheme: InterfaceTheme.dark,
      whisperModel: 'whisper-small',
      automaticVoice: false,
      voice: 'xenia',
      originalVoice: true,
      voiceBank: false,
      overlapVoices: true,
      startPaused: false,
      showFrameOverlay: true,
      screenVoices: true,
      computeDevice: ComputeDevice.gpu,
      pinned: {ComputeStage.recognition: ComputeBackend.vulkan},
      // Every combination but one removed, which must stay removed.
      hotkeys: {HotkeyAction.pause: Hotkey.defaultPause},
    );

    await service.save(written);
    final read = await service.load();

    expect(read.toJson(), written.toJson());
  });
}
