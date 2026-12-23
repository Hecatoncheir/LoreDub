// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

/// Draws the screenshots `README.md` and the landing page show, so a screen
/// that changes does not go on being illustrated by the one it replaced.
///
/// Эталоны и сравнение выполняются в Linux с версией Flutter из CI.
/// ```bash
/// flutter test test/screenshots.dart --update-goldens
/// ```
///
/// It is a widget test rather than a running app: the state is staged, so
/// the pictures hold the same cast and the same phrases in both languages
/// and can be drawn again after any change. The name carries no `_test`
/// suffix, so CI runs it separately.
library;

import 'dart:convert';

import 'package:flutter/services.dart' show FontLoader, MethodChannel, rootBundle;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lore_dub/l10n/app_localizations.dart';
import 'package:lore_dub/src/data/repositories/model_repository.dart';
import 'package:lore_dub/src/data/repositories/runtime_repository.dart';
import 'package:lore_dub/src/data/repositories/session_repository.dart';
import 'package:lore_dub/src/data/repositories/settings_repository.dart';
import 'package:lore_dub/src/data/repositories/update_repository.dart';
import 'package:lore_dub/src/data/services/model_catalog.dart';
import 'package:lore_dub/src/data/services/model_storage_service.dart';
import 'package:lore_dub/src/data/services/notification_service.dart';
import 'package:lore_dub/src/data/services/runtime_storage_service.dart';
import 'package:lore_dub/src/data/services/settings_service.dart';
import 'package:lore_dub/src/data/services/update_service.dart';
import 'package:lore_dub/src/domain/app_release.dart';
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/dubbing_preset.dart';
import 'package:lore_dub/src/domain/compute_device.dart';
import 'package:lore_dub/src/domain/character.dart';
import 'package:lore_dub/src/domain/game_process.dart';
import 'package:lore_dub/src/domain/glossary.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/ocr_region.dart';
import 'package:lore_dub/src/domain/pipeline_graph.dart';
import 'package:lore_dub/src/domain/pipeline_state.dart';
import 'package:lore_dub/src/domain/saved_pipeline.dart';
import 'package:material_ui/material_ui.dart';

import 'support/staged_dashboard.dart';

import 'package:lore_dub/src/domain/capture_sources.dart';
import 'package:lore_dub/src/ui/common/bloc/session_bloc.dart';
import 'package:lore_dub/src/ui/common/bloc/transcript_bloc.dart';
import 'package:lore_dub/src/ui/glossary/bloc/glossary_bloc.dart';
import 'package:lore_dub/src/ui/graph/bloc/pipeline_graph_bloc.dart';
import 'package:lore_dub/src/ui/graph/node_faces.dart';
import 'package:lore_dub/src/ui/shell/bloc/navigation_cubit.dart';
import 'package:lore_dub/src/ui/shell/dashboard_scaffold.dart';
import 'package:lore_dub/src/ui/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/mock_blocs.dart';

import 'package:lore_dub/src/ui/characters/bloc/voice_capture_bloc.dart';

import 'support/fakes/memory_native.dart';

/// The size the pictures have always been kept at, and the one the page and
/// the readme lay out for.
const shot = Size(1400, 920);

/// The cast the pictures are drawn with: a name in each language, so the
/// Russian and the English picture say the same thing.
const cast = {
  'ru': [
    Character(id: 'guard', name: 'Стражник', vector: [0.2, 0.4], seconds: 2.4, gender: 'male'),
    Character(
      id: 'smith',
      name: 'Кузнец',
      vector: [0.1, 0.9],
      seconds: 3.1,
      gender: 'male',
      voicedBy: 'guard',
    ),
    Character(
      id: 'herbalist',
      name: 'Травница',
      vector: [0.7, 0.3],
      seconds: 4.2,
      gender: 'female',
    ),
  ],
  'en': [
    Character(id: 'guard', name: 'Guard', vector: [0.2, 0.4], seconds: 2.4, gender: 'male'),
    Character(
      id: 'smith',
      name: 'Smith',
      vector: [0.1, 0.9],
      seconds: 3.1,
      gender: 'male',
      voicedBy: 'guard',
    ),
    Character(
      id: 'herbalist',
      name: 'Herbalist',
      vector: [0.7, 0.3],
      seconds: 4.2,
      gender: 'female',
    ),
  ],
};

/// One pack, so the picture shows what a set of cards passed on in a single
/// file looks like.
const packs = {
  'ru': [
    CharacterPack(id: 'port', name: 'Старый порт', characterIds: ['guard', 'smith']),
  ],
  'en': [
    CharacterPack(id: 'port', name: 'The old harbour', characterIds: ['guard', 'smith']),
  ],
};

/// What the player of the pictures has written down: one idiom the model
/// takes literally, and one name it leaves in Latin script.
const glossaryRu = Glossary(
  entries: [
    GlossaryEntry(
      kind: GlossaryKind.phrase,
      source: 'Fire in the hole!',
      reading: '\u041b\u043e\u0436\u0438\u0441\u044c!',
    ),
    GlossaryEntry(
      kind: GlossaryKind.phrase,
      source: 'Watch your six.',
      reading: '\u0421\u0437\u0430\u0434\u0438!',
    ),
    GlossaryEntry(
      kind: GlossaryKind.name,
      source: 'Hollowvale',
      reading: '\u0425\u043e\u043b\u043b\u043e\u0443\u0432\u0435\u0439\u043b',
    ),
    GlossaryEntry(
      kind: GlossaryKind.word,
      source: '\u0425\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435',
      reading: '\u0423\u0431\u0435\u0436\u0438\u0449\u0435',
    ),
  ],
);

/// The same glossary sorted into the two packs the scheme of the pictures
/// draws, both switched on: the shouts, answered whole on what whisper
/// heard, and the game's own name and word, put right on the translation.
Glossary packedGlossary(String language) {
  final phrases = [
    for (final entry in glossaryRu.of(GlossaryKind.phrase)) entry.packKey,
  ];
  return Glossary(
    entries: glossaryRu.entries,
    packs: [
      GlossaryPack(
        id: 'shouts',
        name: language == 'ru' ? 'Боевые крики' : 'Battle cries',
        entryKeys: phrases,
        active: true,
      ),
      GlossaryPack(
        id: 'vale',
        name: 'Hollowvale',
        entryKeys: [
          for (final entry in glossaryRu.entries)
            if (!phrases.contains(entry.packKey)) entry.packKey,
        ],
        active: true,
      ),
    ],
  );
}

/// The two packs on the scheme of the pictures, over the line: the shouts
/// between whisper and the voice, the game's words over the translator.
const drawnPacks = [
  GlossaryPlacement(nodeId: 'glossary:1', packId: 'shouts', feed: GlossaryFeed.recognition),
  GlossaryPlacement(nodeId: 'glossary:2', packId: 'vale', feed: GlossaryFeed.translation),
];
const drawnPacksAt = {
  'glossary:1': GraphPoint(600, 20),
  'glossary:2': GraphPoint(940, 20),
};

/// Where the game of the pictures writes its subtitles: a band across the
/// lower middle of the window, clear of the quest in the corner.
const subtitles = AppSettings(
  ocrRegion: OcrRegion(left: 0.12, top: 0.74, right: 0.88, bottom: 0.95),
);

/// The game the pictures are taken over: a name of nobody's, so no real
/// title is put in a place that would read as an endorsement.
const game = GameProcess(pid: 8124, name: 'HollowVale.exe', path: r'D:\Games\HollowVale.exe');

/// What the transcript reads in the picture: the original above, the dubbing
/// under it.
const lines = {
  'ru': [
    (
      'That armor will not stop an arrow.',
      'Эта броня не остановит стрелу.',
      'character:guard',
      1673,
    ),
    ('Archers on the wall.', 'Лучники на стене.', 'character:smith', 1563),
  ],
  // The interface speaks English; the dubbing is Russian all the same, the
  // one language LoreDub dubs into.
  'en': [
    (
      'That armor will not stop an arrow.',
      'Эта броня не остановит стрелу.',
      'character:guard',
      1673,
    ),
    ('Archers on the wall.', 'Лучники на стене.', 'character:smith', 1563),
  ],
};

/// What the snippet screen has been asked to read: a quest and a line of a
/// letter, the kind of text a game leaves on the screen rather than speaks.
const snippets = {
  'ru': [
    (
      'Return to the harbour before the tide turns.',
      'Вернитесь в гавань, пока не сменился прилив.',
    ),
    ('The seal is broken. Read it alone.', 'Печать сломана. Прочтите его в одиночестве.'),
  ],
  'en': [
    (
      'Return to the harbour before the tide turns.',
      'Вернитесь в гавань, пока не сменился прилив.',
    ),
    ('The seal is broken. Read it alone.', 'Печать сломана. Прочтите его в одиночестве.'),
  ],
};

/// The voices the session has heard, as the scene list shows them: two of
/// the player's own cards — one of them read by the other, the way the
/// graph was drawn — and one the game's bank founded by itself.
const heard = [
  SceneSpeaker(
    key: 'character:guard',
    line: 'That armor will not stop an arrow.',
    lines: 12,
    seconds: 2.4,
  ),
  SceneSpeaker(key: 'character:smith', line: 'Archers on the wall.', lines: 5, seconds: 1.8),
  SceneSpeaker(key: 'timbre:2', line: 'The gate holds until dawn.', lines: 3, seconds: 1.2),
];

/// Nothing here reaches the network or the notification centre.
final http.Client _offline = MockClient((_) async => http.Response('offline', 503));
final FlutterLocalNotificationsPlugin _silent = FlutterLocalNotificationsPlugin();

/// The sidebar reads the version off the platform, which a test has none of.
void nameTheVersion() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('dev.fluttercommunity.plus/package_info'),
    (call) async => <String, String>{
      'appName': 'LoreDub',
      'packageName': 'com.loredub.LoreDub',
      'version': '0.15.0',
      'buildNumber': '20',
    },
  );
}

/// A widget test draws text as boxes, and icons as empty squares, until the
/// real faces are loaded. The manifest carries them all — the three of the
/// interface and the Material icons with them.
Future<void> loadFonts() async {
  final manifest = (json.decode(await rootBundle.loadString('FontManifest.json')) as List<Object?>)
      .cast<Map<String, Object?>>();
  for (final family in manifest) {
    final loader = FontLoader(family['family']! as String);
    for (final font in (family['fonts']! as List<Object?>).cast<Map<String, Object?>>()) {
      loader.addFont(rootBundle.load(font['asset']! as String));
    }
    await loader.load();
  }
}

void main() {
  setUpAll(loadFonts);
  setUp(nameTheVersion);

  StagedDashboard buildCubits({GlossaryBloc? glossary, VoiceCaptureBloc? capture}) {
    SharedPreferences.setMockInitialValues({});
    final cubits = StagedDashboard(
      SessionRepository(memoryEngine()),
      SettingsRepository(SettingsService()),
      ModelRepository(ModelStorageService()),
      RuntimeRepository(RuntimeStorageService()),
      UpdateRepository(UpdateService(client: _offline), NotificationService(plugin: _silent)),
      glossaryBloc: glossary,
      captureBloc: capture,
    );
    addTearDown(cubits.dispose);
    return cubits;
  }

  /// Draws [cubits] at the size the pictures are kept at and writes the
  /// frame to `docs/screenshots/<name>-<language>.png`.
  Future<void> shoot(
    WidgetTester tester,
    StagedDashboard cubits,
    String name,
    String language, {
    double scroll = 0,
    bool dark = false,
  }) async {
    tester.view.physicalSize = shot;
    tester.view.devicePixelRatio = 1;
    // The window stands on a monitor, not on the window: the frame over the
    // game is drawn in the shape of the screen it would be read from.
    tester.view.display.size = const Size(1920, 1080);
    tester.view.display.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.display.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: (dark ? AppTheme.dark : AppTheme.light).withNodeFaces(
          NodeFaces.from(dark ? LoreDubColors.dark : LoreDubColors.light),
        ),
        locale: Locale(language),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: cubits.provide(const DashboardScaffold()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    if (scroll != 0) {
      // Taken by the empty right margin of the page, which carries no slider
      // a drag could move instead.
      await tester.dragFrom(const Offset(1350, 700), Offset(0, -scroll));
      await tester.pumpAndSettle();
    }
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../docs/screenshots/$name-$language.png'),
    );
  }

  /// A machine that has downloaded what it dubs with — one recognition
  /// build, the pair of the language it dubs into, and the converter that
  /// carries a timbre — rather than every language at once.
  List<ModelInstallState> catalogue(String language) => [
    for (final model in modelCatalog)
      ModelInstallState(
        model: model,
        installed: model.language == null
            ? model.id == 'whisper-small' || model.kind == ModelKind.voiceConversion
            : model.language == 'ru',
      ),
  ];

  StagedDashboard stage(
    String language, {
    required DashboardSection section,
    LiveView liveView = LiveView.dubbing,
    ScreenView screenView = ScreenView.reading,
    PipelineLayout screenLayout = PipelineLayout.screenStandard,
    AppSettings settings = const AppSettings(),
    PipelineStatus status = PipelineStatus.idle,
    PipelineSession session = PipelineSession.live,
    List<TranscriptEntry> transcript = const [],
    List<SceneSpeaker> speakers = const [],
    List<TranscriptEntry> snapshots = const [],
    List<CastPlacement> placed = const [],
    List<GlossaryPlacement> packsPlaced = const [],
    Glossary glossary = Glossary.empty,
    Map<String, GraphPoint> where = const {},
    String? chosen,
  }) {
    final cubits = buildCubits(
      glossary: glossaryShowing(GlossaryState(glossary: glossary, loaded: true)),
      capture: captureShowing(const VoiceCaptureState(clips: {'guard', 'smith', 'herbalist'})),
    );
    cubits.stageSection(section, liveView, screenView);
    cubits.stageUpdates(const UpdateState(currentVersion: '0.15.0'));
    final showRecommended =
        section == DashboardSection.models ||
        liveView == LiveView.scheme ||
        screenView == ScreenView.scheme;
    final configured = showRecommended ? DubbingPreset.recommended.apply(settings) : settings;
    cubits.settingsRepository.seed(
      configured.copyWith(
        interfaceLanguage: language,
        whisperModel: showRecommended ? configured.whisperModel : 'whisper-small',
        targetLanguage: 'ru',
        sourceLanguage: 'en',
        detectSourceLanguage: false,
        originalVoice: true,
        voiceBank: true,
      ),
    );
    cubits.stageInstalled(
      availability: showRecommended
          ? const ComputeAvailability(
              adapters: [GraphicsAdapter(name: 'NVIDIA', vendor: GraphicsVendor.nvidia)],
              cudaDriver: true,
              installedRuntimes: {'torch-cuda'},
            )
          : const ComputeAvailability(),
      models: showRecommended
          ? [
              for (final model in modelCatalog)
                ModelInstallState(
                  model: model,
                  installed: DubbingPreset.recommended.packages.contains(model.id),
                ),
            ]
          : catalogue(language),
    );
    cubits.stageSession(
      SessionState(
        status: status,
        session: session,
      ),
    );
    cubits.stageLists(
      TranscriptState(transcript: transcript, speakers: speakers, snapshots: snapshots),
    );
    cubits.sourcesRepository.seed(const CaptureSources(processes: [game], selected: game));
    // The cards are the repository's, which the cast screen and the canvas
    // both read; which of them has a clip to play is the capture's.
    cubits.cast.seed(CharacterLibrary(characters: cast[language]!, packs: packs[language]!));
    // The glossary the canvas draws its packs from; the glossary screen's
    // own is the mock's above.
    cubits.stageGlossary(packedGlossary(language));
    final layout = PipelineLayout(
      cast: placed,
      glossaries: packsPlaced,
      // Placed by hand, so the wire runs the way the signal does: the card
      // whose part is handed on to the left of the card that reads it, and
      // the copy that takes the part next to the part itself.
      positions: {...PipelineLayout.standardPositions, ...where},
    );
    cubits.stageScheme(
      layout: layout,
      // Two kept schemes on the shelf, so the pictures on their cards are in
      // the screenshot the readme shows.
      shelf: [
        SavedPipeline(
          id: 's1',
          name: language == 'ru' ? 'Вечер в таверне' : 'An evening at the inn',
          layout: layout,
          readers: const {'smith': 'guard'},
        ),
        SavedPipeline(
          id: 's2',
          name: language == 'ru' ? 'Весь звук системы' : 'The whole output',
          layout: PipelineLayout.standard,
        ),
      ],
    );
    // The Screen page's scheme, which keeps an arrangement of its own.
    cubits.stageScreenScheme(layout: screenLayout);
    // The node the panel is open on, where a shot wants one.
    if (chosen != null) cubits.graph.add(PipelineNodeSelected(chosen));
    return cubits;
  }

  for (final language in ['ru', 'en']) {
    testWidgets('the graph, in $language', (tester) async {
      // The smith's part is read by the guard, whose card is drawn twice:
      // once among the voices the game speaks, and once beside the smith,
      // where it takes that part over. The copy is not one of the game's
      // own voices, so no dashed line reaches it.
      const copy = 'character:guard#2';
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.live,
          liveView: LiveView.scheme,
          placed: [
            CastPlacement.of('smith'),
            const CastPlacement(nodeId: copy, characterId: 'guard', heard: false),
            CastPlacement.of('guard'),
          ],
          packsPlaced: drawnPacks,
          where: {
            PipelineNodeIds.character('smith'): PipelineLayout.castPlace(0),
            copy: PipelineLayout.castPlace(1),
            PipelineNodeIds.character('guard'): PipelineLayout.castPlace(2),
            ...drawnPacksAt,
          },
        ),
        'pipeline',
        language,
      );
    });

    testWidgets('the node panel, in $language', (tester) async {
      // The same scheme with a card chosen, which is what the panel is
      // drawn from: it stands down the right edge in that card's own
      // colours, with that card's icon in its head.
      const copy = 'character:guard#2';
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.live,
          liveView: LiveView.scheme,
          placed: [
            CastPlacement.of('smith'),
            const CastPlacement(nodeId: copy, characterId: 'guard', heard: false),
            CastPlacement.of('guard'),
          ],
          packsPlaced: drawnPacks,
          where: {
            PipelineNodeIds.character('smith'): PipelineLayout.castPlace(0),
            copy: PipelineLayout.castPlace(1),
            PipelineNodeIds.character('guard'): PipelineLayout.castPlace(2),
            ...drawnPacksAt,
          },
          chosen: PipelineNodeIds.character('guard'),
        ),
        'inspector',
        language,
      );
    });

    testWidgets('the cast, in $language', (tester) async {
      await shoot(
        tester,
        stage(language, section: DashboardSection.characters),
        'characters',
        language,
      );
    });

    testWidgets('the glossary, in $language', (tester) async {
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.glossary,
          // Readings are in the dubbing language, which is Russian either way.
          glossary: glossaryRu,
        ),
        'glossary',
        language,
      );
    });

    testWidgets('the models, in $language', (tester) async {
      await shoot(tester, stage(language, section: DashboardSection.models), 'models', language);
    });

    testWidgets('the settings, in $language', (tester) async {
      await shoot(
        tester,
        stage(language, section: DashboardSection.settings),
        'settings',
        language,
      );
    });

    testWidgets('the snippet, in $language', (tester) async {
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.snapshot,
          snapshots: [
            for (final snippet in snippets[language]!)
              TranscriptEntry(
                original: snippet.$1,
                english: snippet.$1,
                translated: snippet.$2,
                latency: const Duration(milliseconds: 940),
              ),
          ],
        ),
        'snapshot',
        language,
      );
    });

    testWidgets('the screen\'s scheme, in $language', (tester) async {
      // The text off the screen through a pack of shouts and the translator
      // into the voice, the game's sound through the detection into it, and
      // two cards of the cast the voice hands the lines to.
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.snapshot,
          screenView: ScreenView.scheme,
          settings: subtitles.copyWith(screenVoices: true),
          screenLayout: PipelineLayout(
            // The smith's part is read by the guard, so the smith stands
            // first and the line between them runs the way the signal does.
            cast: [CastPlacement.of('smith'), CastPlacement.of('guard')],
            glossaries: const [
              GlossaryPlacement(
                nodeId: 'glossary:1',
                packId: 'shouts',
                feed: GlossaryFeed.recognition,
              ),
            ],
            positions: {
              ...PipelineLayout.screenPositions,
              PipelineNodeIds.character('smith'): PipelineLayout.castPlace(0),
              PipelineNodeIds.character('guard'): PipelineLayout.castPlace(1),
              'glossary:1': const GraphPoint(170, 20),
            },
          ),
        ),
        'screen-pipeline',
        language,
      );
    });

    testWidgets('the screen read, in $language', (tester) async {
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.snapshot,
          settings: subtitles,
          status: PipelineStatus.listening,
          session: PipelineSession.screen,
          transcript: [
            for (final snippet in snippets[language]!)
              TranscriptEntry(
                original: snippet.$1,
                english: snippet.$1,
                translated: snippet.$2,
                latency: const Duration(milliseconds: 910),
              ),
          ],
          snapshots: [
            for (final snippet in snippets[language]!.take(1))
              TranscriptEntry(
                original: snippet.$1,
                english: snippet.$1,
                translated: snippet.$2,
                latency: const Duration(milliseconds: 940),
              ),
          ],
        ),
        'ocr-live',
        language,
      );
    });

    testWidgets('live, in $language', (tester) async {
      await shoot(
        tester,
        stage(
          language,
          section: DashboardSection.live,
          status: PipelineStatus.listening,
          speakers: heard,
          transcript: [
            for (final line in lines[language]!)
              TranscriptEntry(
                original: line.$1,
                english: line.$1,
                translated: line.$2,
                latency: Duration(milliseconds: line.$4),
                speaker: line.$3,
              ),
          ],
        ),
        'live',
        language,
      );
    });
  }

  // The window turned over. Three screens rather than all nine, and in one
  // language: what the dark has to answer for is the colours, and a screen
  // says that in either language. The scheme is among them because the
  // faces of its nodes are built from the same roles and are the likeliest
  // to come out wrong.
  testWidgets('the settings, in the dark', (tester) async {
    await shoot(
      tester,
      stage('ru', section: DashboardSection.settings),
      'settings-dark',
      'ru',
      dark: true,
    );
  });

  testWidgets('the graph, in the dark', (tester) async {
    await shoot(
      tester,
      stage(
        'ru',
        section: DashboardSection.live,
        liveView: LiveView.scheme,
        placed: [CastPlacement.of('smith'), CastPlacement.of('guard')],
        packsPlaced: drawnPacks,
        where: {
          PipelineNodeIds.character('smith'): PipelineLayout.castPlace(0),
          PipelineNodeIds.character('guard'): PipelineLayout.castPlace(1),
          ...drawnPacksAt,
        },
      ),
      'graph-dark',
      'ru',
      dark: true,
    );
  });

  testWidgets('live, in the dark', (tester) async {
    await shoot(
      tester,
      stage(
        'ru',
        section: DashboardSection.live,
        status: PipelineStatus.listening,
        speakers: heard,
        transcript: [
          for (final line in lines['ru']!)
            TranscriptEntry(
              original: line.$1,
              english: line.$1,
              translated: line.$2,
              latency: Duration(milliseconds: line.$4),
              speaker: line.$3,
            ),
        ],
      ),
      'live-dark',
      'ru',
      dark: true,
    );
  });
}
