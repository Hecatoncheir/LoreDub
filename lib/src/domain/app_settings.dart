// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'dart:convert';

import 'app_settings_json.dart';
import 'compute_device.dart';
import 'hotkey.dart';
import 'model_package.dart';

export 'hotkey.dart';
import 'ocr_region.dart';
import 'spoken_language.dart';

enum Translator { marian, gigaChat }

enum RussianSpeech { vosk, gigaEdge }

enum AudioCaptureSource { process, system }

/// Which of the two the interface is drawn in, or Windows' own answer.
///
/// The dubbing window usually stands beside a game that has taken the
/// screen, so how bright it is in the dark is the player's own business
/// rather than the system's -- but following the system is what most of
/// them will want, so it is where this starts.
enum InterfaceTheme { system, light, dark }

/// Where the screen session takes its text from: the window of the game it
/// was given, or everything the monitors show.
///
/// The window is the better of the two where it works -- text is read only
/// while the game is in front, so LoreDub's own window over it cannot pass
/// for subtitles -- but a game that keeps no ordinary window, or a launcher
/// or a browser beside it, is only readable off the screen itself.
enum ScreenSource { gameWindow, wholeScreen }

/// How the dubbing voice is picked, as the interface offers it. What is
/// stored is [AppSettings.automaticVoice] and [AppSettings.originalVoice].
enum VoiceMode { automatic, chosen, original }

class AppSettings {
  const AppSettings({
    this.captureRouted = true,
    this.targetLanguage = 'ru',
    this.translator = Translator.marian,
    this.russianSpeech = RussianSpeech.vosk,
    this.originalVolume = 0.18,
    this.duckWhileSpeaking = true,
    this.showFrameOverlay = false,
    this.screenVoices = false,
    this.hurryWhenQueued = true,
    this.roughRecognition = false,
    this.ttsSpeed = 1.12,
    this.cpuThreads = 4,
    this.ocrRegion = OcrRegion.standard,
    this.modelProxyUrl = '',
    this.audioCaptureSource = AudioCaptureSource.process,
    this.screenSource = ScreenSource.gameWindow,
    this.pythonExecutable = '',
    this.detectSourceLanguage = true,
    this.sourceLanguage = fallbackSpokenLanguage,
    this.screenLanguage = fallbackSpokenLanguage,
    this.interfaceLanguage = defaultInterfaceLanguage,
    this.interfaceScale = 1,
    this.interfaceTheme = InterfaceTheme.system,
    this.whisperModel = '',
    this.automaticVoice = true,
    this.voice = '',
    this.originalVoice = false,
    this.voiceBank = true,
    this.overlapVoices = false,
    this.startPaused = true,
    this.hotkeys = defaultHotkeys,
    this.computeDevice = ComputeDevice.auto,
    this.pinned = const {},
  });

  /// The combinations a fresh install binds.
  static const defaultHotkeys = {
    HotkeyAction.togglePause: Hotkey.defaultTogglePause,
    HotkeyAction.pause: Hotkey.defaultPause,
    HotkeyAction.resume: Hotkey.defaultResume,
    HotkeyAction.snapshot: Hotkey.defaultSnapshot,
    HotkeyAction.frame: Hotkey.defaultFrame,
    HotkeyAction.frameOverlay: Hotkey.defaultFrameOverlay,
  };

  /// Whether the capture is wired into the pipeline at all. Taken apart on
  /// the graph nothing is fed to the stages: the session cannot start until
  /// a link is drawn back.
  final bool captureRouted;

  /// The language the dubbing speaks: a voice and, unless it is English, a
  /// translator (`dubbingLanguages`).
  final String targetLanguage;
  final Translator translator;
  final RussianSpeech russianSpeech;

  bool get usesGigaEdge => targetLanguage == 'ru' && russianSpeech == RussianSpeech.gigaEdge;

  bool gigaChatFor(String language) => language == 'ru' && translator == Translator.gigaChat;
  bool get usesGigaChat => gigaChatFor(targetLanguage);
  final double originalVolume;

  /// Whether the game is turned down only while the translation speaks,
  /// rather than from the start of the session to its end. Off, music and
  /// effects stay under the dubbing the whole evening; on, they play at
  /// their own volume between lines and step aside for each one.
  final bool duckWhileSpeaking;

  /// Whether the game is listened to while its subtitles are read, so the
  /// voice speaking as a line appeared can be placed and laid over the
  /// reading of it.
  ///
  /// Nothing of that sound is recognized -- the words come off the frame --
  /// and it is the converter that hears who is speaking, so this asks for
  /// it the way the original voice does.
  final bool screenVoices;

  /// Whether the subtitle frame is drawn over the game itself, so the
  /// player can see where their words are read from without looking away
  /// from it. It outlives a session: what it shows is where the next one
  /// will read, and aiming the frame is most of what it is for.
  final bool showFrameOverlay;

  /// Whether a line is read faster while others are already waiting for the
  /// voice. Off, every line is read at the pace the player set, and a queue
  /// is simply time spent further behind the game.
  final bool hurryWhenQueued;

  /// Whether whisper is asked to listen to a shortened stretch of sound.
  ///
  /// Recognition is the larger half of the delay before a line is heard, and
  /// nearly all of it is the encoder, which works over a fixed window
  /// whatever the phrase is worth. Shortening the window is the one knob that
  /// moved it: over nine clips it took 897 ms against 1329, and the words
  /// came back the same on all nine, two of them differing by a comma. It is
  /// off by default because the cost is paid on the phrases that were already
  /// hard -- shortened further, whisper began repeating itself.
  final bool roughRecognition;

  /// The loudest the game is left while it is dubbed. Past this it talks
  /// over the translation rather than under it.
  static const loudestDuck = 0.5;

  /// The quietest the game may be put while its own sound is what the
  /// pipeline listens to, and the floor both volume sliders stop at.
  ///
  /// Windows takes the process-loopback tap after the session volume, so
  /// turning the game down turns the capture down with it: measured against
  /// a tone of raw peak 2614, half volume gave 1308, 18% gave 472, and zero
  /// gave nothing at all — not one segment in eight seconds. Silenced
  /// outright the pipeline would listen to silence and never dub a word, and
  /// since capture decides what is speech from this same ducked signal, the
  /// quiet lines of a game are lost well before zero.
  static const audibleDuck = 0.1;

  /// The step both volume sliders move in, so a number set on the graph is
  /// one the settings screen can set again.
  static const duckStep = 0.02;

  /// What the game is actually turned down to while it is being listened
  /// to: [originalVolume] held to what the capture can still hear.
  double get duckedVolume => originalVolume.clamp(audibleDuck, loudestDuck);

  /// The notches of a volume slider, from the range it may cover.
  static int get duckDivisions => ((loudestDuck - audibleDuck) / duckStep).round();

  /// The pace the dubbing is read at by the player's own hand. Slower than
  /// [slowestSpeech] it drags behind its own words; faster than
  /// [fastestSpeech] it is heard but no longer followed. A queue may still
  /// hurry a line past the top — that is the moment's doing, not a setting.
  static const slowestSpeech = 0.9;
  static const fastestSpeech = 1.35;
  static const speechStep = 0.025;

  /// The notches of a speed slider, so the two screens agree on them.
  static int get speechDivisions => ((fastestSpeech - slowestSpeech) / speechStep).round();

  /// The pace the player chose, held to the range both screens offer.
  double get chosenSpeed => ttsSpeed.clamp(slowestSpeech, fastestSpeech);

  /// Playback rate of the synthesized speech, applied by the inference worker.
  final double ttsSpeed;
  final int cpuThreads;

  /// The part of the game window subtitle mode reads.
  final OcrRegion ocrRegion;
  final String modelProxyUrl;
  final AudioCaptureSource audioCaptureSource;
  final ScreenSource screenSource;

  /// Whether the frame is measured against the whole screen rather than
  /// against one window -- which is also whether a game has to be named
  /// before the reading can start.
  bool get readsWholeScreen => screenSource == ScreenSource.wholeScreen;
  final String pythonExecutable;

  /// Whether whisper.cpp guesses the language of the game itself.
  final bool detectSourceLanguage;

  /// The language to expect while [detectSourceLanguage] is off.
  final String sourceLanguage;

  /// Language of the interface itself, independent of what is being dubbed.
  final String interfaceLanguage;

  /// How much larger or smaller the whole interface is drawn.
  ///
  /// Windows has a scale of its own, and a player who reads the screen from
  /// across the room has already set it; this is the application's own,
  /// because the dubbing window often sits beside a game that fixed the
  /// resolution, and the system setting is not worth changing for one
  /// window. Held to [smallestScale]..[largestScale] by [chosenScale].
  final double interfaceScale;

  /// Which of the two the window is drawn in.
  final InterfaceTheme interfaceTheme;

  /// Smaller than this the process names and the times are no longer read;
  /// larger, the node canvas has nowhere left to draw a scheme.
  static const smallestScale = 0.8;
  static const largestScale = 1.4;
  static const scaleStep = 0.05;
  static int get scaleDivisions => ((largestScale - smallestScale) / scaleStep).round();

  /// What the interface is actually drawn at: a stored value from another
  /// build, or one written by hand, held to what the screen can carry.
  double get chosenScale => interfaceScale.clamp(smallestScale, largestScale);

  /// Which whisper.cpp model recognition uses, by catalogue id. Empty means
  /// the one the catalogue lists first, which is the smallest.
  final String whisperModel;

  bool get usesGigaAm => whisperModel == gigaAmModelId;

  AppSettings withRecognitionModel(String id) {
    if (id != gigaAmModelId) return copyWith(whisperModel: id);
    return withTargetLanguage('ru').copyWith(
      whisperModel: id,
      detectSourceLanguage: false,
      sourceLanguage: 'en',
    );
  }

  /// Whether the voice follows the original speaker, phrase by phrase, from
  /// the pitch of the captured audio.
  final bool automaticVoice;

  /// The voice to read every line in while [automaticVoice] is off. Empty
  /// means the one the catalogue names for the language.
  final String voice;

  /// Whether each line is also re-voiced in the timbre of the phrase it
  /// answers, over the voice picked the usual way.
  final bool originalVoice;

  /// Whether the original voice keeps a fingerprint of every character it
  /// meets, per game and across sessions, and voices their later lines with
  /// it. Off, the timbre is taken from each line afresh and never stored.
  final bool voiceBank;

  /// Whether a line of another character may start while the current one is
  /// still being spoken. A character never talks over themselves either way.
  ///
  /// Off by default. Overlapping keeps the dubbing closer to a quick
  /// exchange, but two voices at once is two lines the player has to follow
  /// at once, and a scene read one line after another is the one that can be
  /// understood. The player who would rather be current than clear turns it
  /// on.
  final bool overlapVoices;

  /// «Эфир» готовит модели и ждёт нажатия «Продолжить».
  final bool startPaused;

  /// The system-wide combination bound to each action. An action missing
  /// from it has none: the player removed it, and it is left to its button.
  final Map<HotkeyAction, Hotkey> hotkeys;

  /// Pauses and resumes a running session.
  Hotkey? get togglePauseHotkey => hotkeys[HotkeyAction.togglePause];
  Hotkey? get pauseHotkey => hotkeys[HotkeyAction.pause];
  Hotkey? get resumeHotkey => hotkeys[HotkeyAction.resume];

  /// Held down to select an area of the screen to translate once.
  Hotkey? get snapshotHotkey => hotkeys[HotkeyAction.snapshot];

  /// Held over the running game to draw the subtitle frame where the game
  /// actually writes, instead of guessing at it on a picture of the screen.
  Hotkey? get frameHotkey => hotkeys[HotkeyAction.frame];

  /// Pressed to show the frame over the game or take it off again, without
  /// leaving the game to find the switch.
  Hotkey? get frameOverlayHotkey => hotkeys[HotkeyAction.frameOverlay];

  /// Which of the three modes the voice is in; the original voice wins over
  /// the automatic one, which it keeps underneath.
  VoiceMode get voiceMode {
    if (originalVoice) return VoiceMode.original;
    return automaticVoice ? VoiceMode.automatic : VoiceMode.chosen;
  }

  /// The combination bound to [action], or null when it has none.
  Hotkey? hotkeyFor(HotkeyAction action) => hotkeys[action];

  /// These settings with [action] bound to [hotkey], or unbound for null.
  AppSettings withHotkey(HotkeyAction action, Hotkey? hotkey) => copyWith(
    hotkeys: {
      for (final MapEntry(:key, :value) in hotkeys.entries)
        if (key != action) key: value,
      action: ?hotkey,
    },
  );

  /// Switches the voice mode. The original voice keeps [automaticVoice] as
  /// it was: it only decides the base voice under the original's timbre.
  AppSettings withVoiceMode(VoiceMode mode) => switch (mode) {
    VoiceMode.automatic => copyWith(automaticVoice: true, originalVoice: false),
    VoiceMode.chosen => copyWith(automaticVoice: false, originalVoice: false),
    VoiceMode.original => copyWith(originalVoice: true),
  };

  /// What the user asked the pipeline to run on, as a whole.
  final ComputeDevice computeDevice;

  /// What a single stage was pinned to, overriding [computeDevice]. A
  /// stage missing from it follows the preset.
  final Map<ComputeStage, ComputeBackend> pinned;

  ComputeBackend? backendOverride(ComputeStage stage) => pinned[stage];

  /// GigaAM использует тот же ONNX Runtime, что и синтез. CUDA и Vulkan
  /// от whisper.cpp для него не подходят. Выбор устройства остаётся отдельным.
  ComputeStage runtimeStage(ComputeStage stage) =>
      stage == ComputeStage.recognition && usesGigaAm ? ComputeStage.speech : stage;

  /// What a stage will actually run on, given what the machine offers.
  ComputeBackend backendFor(ComputeStage stage, ComputeAvailability availability) =>
      resolveComputeBackend(
        stage: runtimeStage(stage),
        device: computeDevice,
        availability: availability,
        override: backendOverride(stage),
      );

  /// Pins one stage, leaving the others as they were.
  AppSettings withBackend(ComputeStage stage, ComputeBackend backend) =>
      copyWith(pinned: {...pinned, stage: backend});

  /// Applies a preset, dropping every per-stage pin so the preset is what the
  /// interface then shows.
  AppSettings withComputeDevice(ComputeDevice device) =>
      copyWith(computeDevice: device, pinned: const {});

  /// What the text on the screen is written in: English, which the
  /// translators read and turn into the dubbing language, or the dubbing
  /// language itself, which is then voiced as it is. Windows OCR detects
  /// nothing, so it is named rather than found, and nothing translates out
  /// of any other language, so there is no third.
  ///
  /// Its own setting rather than [sourceLanguage] read a second way. The
  /// two were one field, so naming the screen's text as Russian named the
  /// game's speech as Russian too -- and the graph, which draws the dubbing
  /// of sound and nothing else, redrew its translator around a choice made
  /// on another page.
  final String screenLanguage;

  /// What the Screen page reads and what it says it in, chosen together:
  /// the user asked for the language picked there to be the one the models
  /// screen shows, so [dubbing] is the dubbing language itself. [text] is
  /// [dubbing], voiced as it is, or English, which the translator turns
  /// into it.
  AppSettings withScreenLanguages({required String text, required String dubbing}) =>
      withTargetLanguage(dubbing).copyWith(screenLanguage: text);

  /// [language] as the dubbing language, wherever it is chosen. Text on the
  /// screen in the old one is read as English from now on: nothing
  /// translates out of it, and its voice is no longer the one loaded.
  AppSettings withTargetLanguage(String language) => copyWith(
    targetLanguage: language,
    whisperModel: usesGigaAm && language != 'ru' ? '' : whisperModel,
    screenLanguage: screenLanguage == language ? language : fallbackSpokenLanguage,
  );

  /// [screenLanguage] held to what the models can do -- the dubbing language
  /// or English -- for settings built by hand rather than through the two
  /// calls above.
  String get textLanguage =>
      screenLanguage == targetLanguage ? targetLanguage : fallbackSpokenLanguage;

  /// Whether the Screen page translates what it reads: English text, into a
  /// dubbing language that is not English. Text in the dubbing language is
  /// voiced as it is, and its scheme draws the translator stepped over.
  bool get screenTranslates => textLanguage != targetLanguage;

  /// What whisper.cpp should be told to expect.
  /// Whether the dubbing translates at all. Whisper hands English over
  /// whatever the game speaks, so a session dubbing into English has nothing
  /// to translate -- no translator is loaded, and the canvas draws the stage
  /// stepped over.
  bool get translates => targetLanguage != untranslatedDubbingLanguage;

  String get effectiveSourceLanguage => detectSourceLanguage ? autoSpokenLanguage : sourceLanguage;

  /// Equal when they would be written the same: [AppSettingsJson.toJson] is
  /// the one list of every setting there is, so a field added there is
  /// compared without a third list to forget it in.
  @override
  bool operator ==(Object other) => other is AppSettings && _written == other._written;

  @override
  int get hashCode => _written.hashCode;

  String get _written => jsonEncode(toJson());

  AppSettings copyWith({
    bool? captureRouted,
    String? targetLanguage,
    Translator? translator,
    RussianSpeech? russianSpeech,
    double? originalVolume,
    bool? duckWhileSpeaking,
    bool? showFrameOverlay,
    bool? screenVoices,
    bool? hurryWhenQueued,
    bool? roughRecognition,
    double? ttsSpeed,
    int? cpuThreads,
    OcrRegion? ocrRegion,
    String? modelProxyUrl,
    AudioCaptureSource? audioCaptureSource,
    ScreenSource? screenSource,
    String? pythonExecutable,
    bool? detectSourceLanguage,
    String? sourceLanguage,
    String? screenLanguage,
    String? interfaceLanguage,
    double? interfaceScale,
    InterfaceTheme? interfaceTheme,
    String? whisperModel,
    bool? automaticVoice,
    String? voice,
    bool? originalVoice,
    bool? voiceBank,
    bool? overlapVoices,
    bool? startPaused,
    Map<HotkeyAction, Hotkey>? hotkeys,
    ComputeDevice? computeDevice,
    Map<ComputeStage, ComputeBackend>? pinned,
  }) => AppSettings(
    captureRouted: captureRouted ?? this.captureRouted,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    translator: translator ?? this.translator,
    russianSpeech: russianSpeech ?? this.russianSpeech,
    originalVolume: originalVolume ?? this.originalVolume,
    duckWhileSpeaking: duckWhileSpeaking ?? this.duckWhileSpeaking,
    showFrameOverlay: showFrameOverlay ?? this.showFrameOverlay,
    screenVoices: screenVoices ?? this.screenVoices,
    hurryWhenQueued: hurryWhenQueued ?? this.hurryWhenQueued,
    roughRecognition: roughRecognition ?? this.roughRecognition,
    ttsSpeed: ttsSpeed ?? this.ttsSpeed,
    cpuThreads: cpuThreads ?? this.cpuThreads,
    ocrRegion: ocrRegion ?? this.ocrRegion,
    modelProxyUrl: modelProxyUrl ?? this.modelProxyUrl,
    audioCaptureSource: audioCaptureSource ?? this.audioCaptureSource,
    screenSource: screenSource ?? this.screenSource,
    pythonExecutable: pythonExecutable ?? this.pythonExecutable,
    detectSourceLanguage: detectSourceLanguage ?? this.detectSourceLanguage,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    screenLanguage: screenLanguage ?? this.screenLanguage,
    interfaceLanguage: interfaceLanguage ?? this.interfaceLanguage,
    interfaceScale: interfaceScale ?? this.interfaceScale,
    interfaceTheme: interfaceTheme ?? this.interfaceTheme,
    whisperModel: whisperModel ?? this.whisperModel,
    automaticVoice: automaticVoice ?? this.automaticVoice,
    voice: voice ?? this.voice,
    originalVoice: originalVoice ?? this.originalVoice,
    voiceBank: voiceBank ?? this.voiceBank,
    overlapVoices: overlapVoices ?? this.overlapVoices,
    startPaused: startPaused ?? this.startPaused,
    hotkeys: hotkeys ?? this.hotkeys,
    computeDevice: computeDevice ?? this.computeDevice,
    pinned: pinned ?? this.pinned,
  );
}
