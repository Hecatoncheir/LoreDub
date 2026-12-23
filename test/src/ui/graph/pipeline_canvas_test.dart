// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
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
import 'package:lore_dub/src/domain/app_settings.dart';
import 'package:lore_dub/src/domain/glossary.dart';
import 'package:lore_dub/src/domain/model_package.dart';
import 'package:lore_dub/src/domain/pipeline_graph.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/staged_dashboard.dart';

import 'package:lore_dub/src/ui/graph/bloc/pipeline_graph_bloc.dart';
import 'package:lore_dub/src/ui/graph/canvas/dot_field_painter.dart';
import 'package:lore_dub/src/ui/graph/canvas/node_metrics.dart';
import 'package:lore_dub/src/ui/graph/canvas/pipeline_canvas.dart';
import 'package:lore_dub/src/ui/graph/inspector/pipeline_inspector.dart';
import 'package:lore_dub/src/ui/shell/bloc/navigation_cubit.dart';
import 'package:lore_dub/src/ui/shell/dashboard_scaffold.dart';
import 'package:lore_dub/src/ui/theme.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/fakes/memory_native.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The graph screen at [size], with every package in place.
  Future<StagedDashboard> pumpGraph(
    WidgetTester tester,
    Size size, {
    AppSettings settings = const AppSettings(),
    bool still = false,
  }) async {
    SharedPreferences.setMockInitialValues(const {});
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final cubits = StagedDashboard(
      SessionRepository(memoryEngine()),
      SettingsRepository(SettingsService()),
      ModelRepository(ModelStorageService()),
      RuntimeRepository(RuntimeStorageService()),
      UpdateRepository(
        UpdateService(
          client: MockClient((_) async => http.Response('offline', 503)),
          // Read from the platform otherwise, which a unit test does not have.
          packageInfo: Future.value(
            PackageInfo(
              appName: 'LoreDub',
              packageName: 'lore_dub',
              version: '0.15.0',
              buildNumber: '20',
            ),
          ),
        ),
        NotificationService(plugin: FlutterLocalNotificationsPlugin()),
      ),
    );
    addTearDown(cubits.dispose);
    cubits.stageSection(DashboardSection.live, LiveView.scheme);
    cubits.settingsRepository.seed(settings);
    cubits.stageInstalled(
      models: [
        for (final model in modelCatalog) ModelInstallState(model: model, installed: true),
      ],
    );
    cubits.stageScheme(layout: const PipelineLayout());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: still
            // A player who has turned animation off in Windows.
            ? Builder(
                builder: (context) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(disableAnimations: true),
                  child: cubits.provide(const DashboardScaffold()),
                ),
              )
            : cubits.provide(const DashboardScaffold()),
      ),
    );
    await tester.pumpAndSettle();
    return cubits;
  }

  /// How long a card takes to answer a change of its own face.
  Duration cardMotion(WidgetTester tester) => tester
      .widget<AnimatedOpacity>(
        find
            .descendant(of: find.byType(PipelineCanvas), matching: find.byType(AnimatedOpacity))
            .first,
      )
      .duration;

  /// The route, which is the one link every scheme has.
  PipelineLink routeOf(StagedDashboard cubits) => cubits.graph.state.graph.linkInto(
    const PipelinePort(PipelineNodeIds.recognition, PipelineSocket.speechIn),
  )!;

  /// The boxes that pick a link up, as they end up on the screen.
  List<Rect> ports(WidgetTester tester) => [
    for (final element
        in find
            .byWidgetPredicate(
              (widget) => widget is MouseRegion && widget.cursor == SystemMouseCursors.precise,
            )
            .evaluate())
      tester.getRect(find.byElementPredicate((other) => other == element)),
  ];

  /// The middle of the one socket of «Оригинальный поток», which is the
  /// port box nearest its title -- the node has no other.
  Offset sourcePort(WidgetTester tester) {
    final title = tester.getCenter(find.text('Оригинальный поток'));
    final boxes = [...ports(tester)]
      ..sort((a, b) => (a.center - title).distance.compareTo((b.center - title).distance));
    return boxes.first.center;
  }

  testWidgets('перетаскивает GigaChat и переключает перевод линией с выхода Whisper', (
    tester,
  ) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    final card = find.text('GigaChat 3.1');
    final before = cubits.graph.state.graph.node(PipelineNodeIds.gigaChat)!.position;
    await tester.drag(card, const Offset(20, 45), kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(cubits.graph.state.graph.node(PipelineNodeIds.gigaChat)!.position, isNot(before));
    final title = tester.getCenter(find.text('Whisper'));
    final sockets = ports(tester).where((b) => b.center.dx > title.dx).toList()
      ..sort((a, b) => (a.center - title).distance.compareTo((b.center - title).distance));
    final gesture = await tester.startGesture(sockets.first.center, kind: PointerDeviceKind.mouse);
    await gesture.moveBy(const Offset(9, 0));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(card.first));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(cubits.settingsRepository.settings.usesGigaChat, isTrue);
    expect(find.text('Установить Ollama'), findsOneWidget);
    expect(find.textContaining('ollama pull'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('translator-marian')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('translator-marian')));
    await tester.pumpAndSettle();
    expect(cubits.settingsRepository.settings.usesGigaChat, isFalse);
  });

  testWidgets('draws a line away rather than snapping it off', (tester) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));

    cubits.graph.add(PipelineLinkCut(routeOf(cubits)));
    // One frame for the bloc to answer, one for the canvas to see it.
    await tester.pump();
    await tester.pump();

    expect(
      tester.hasRunningAnimations,
      isTrue,
      reason: 'the line fades where it lay rather than going between frames',
    );
    await tester.pumpAndSettle();
    expect(cubits.settings.state.settings.captureRouted, isFalse);
  });

  testWidgets('leaves the canvas still where Windows has animation turned off', (tester) async {
    // Windows has a switch for this, and a scheme that insists on moving
    // anyway is exactly what it is turned off to stop.
    await pumpGraph(tester, const Size(1500, 950));
    expect(cardMotion(tester), isNot(Duration.zero), reason: 'a card goes dark over a moment');

    await pumpGraph(tester, const Size(1500, 950), still: true);
    expect(cardMotion(tester), Duration.zero);
  });

  testWidgets('draws a line from socket to socket without a pointer', (tester) async {
    final handle = tester.ensureSemantics();
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    final l10n = await AppLocalizations.delegate.load(const Locale('ru'));
    // The sockets as a reader hears them: whose they are and what they carry.
    SemanticsFinder socket(String node, String carries) =>
        find.semantics.byLabel(l10n.pipelineSocketLabel(node, carries));
    Future<void> activate(SemanticsFinder finder) async {
      tester.semantics.performAction(finder, SemanticsAction.tap);
      // One frame answers the event, the next hands the canvas the state it
      // left behind.
      await tester.pump();
      await tester.pump();
    }

    final speech = socket(l10n.pipelineNodeRecognition, l10n.pipelineSocketSpeech);
    expect(speech, findsOne, reason: 'a socket is named rather than a bare dot');
    expect(
      speech.evaluate().single.value,
      l10n.pipelineSocketLinked,
      reason: 'and says the route already reaches it',
    );

    await activate(socket(l10n.pipelineNodeSource, l10n.pipelineSocketGameAudio));
    expect(cubits.graph.state.drag?.from.socket, PipelineSocket.gameAudio);

    // The same socket again lets the line go; another one joins it.
    await activate(socket(l10n.pipelineNodeSource, l10n.pipelineSocketGameAudio));
    expect(cubits.graph.state.drag, isNull);

    cubits.graph.add(PipelineLinkCut(routeOf(cubits)));
    await tester.pumpAndSettle();
    expect(cubits.settings.state.settings.captureRouted, isFalse);

    await activate(socket(l10n.pipelineNodeSource, l10n.pipelineSocketGameAudio));
    await activate(speech);
    await tester.pumpAndSettle();
    expect(cubits.settings.state.settings.captureRouted, isTrue, reason: 'the route is back');
    handle.dispose();
  });

  testWidgets('puts a pack in the line of text without a pointer, by the sockets a reader hears', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    final l10n = await AppLocalizations.delegate.load(const Locale('ru'));
    cubits.stageGlossary(
      const Glossary(
        packs: [GlossaryPack(id: 'fallout', name: 'Fallout')],
      ),
    );
    cubits.graph.add(const PipelineGlossaryPlaced('fallout'));
    await tester.pumpAndSettle();
    // Named by the pack it reads: every glossary node is titled alike. Text
    // comes in on the left and leaves on the right, in that order.
    final pack = find.semantics.byLabel(
      l10n.pipelineSocketLabel(l10n.pipelineGlossaryNamed('Fallout'), l10n.pipelineSocketText),
    );
    final voice = find.semantics.byLabel(
      l10n.pipelineSocketLabel(l10n.pipelineNodeVoice, l10n.pipelineSocketText),
    );
    expect(pack.first.evaluate().single.value, l10n.pipelineSocketFree);

    tester.semantics.performAction(pack.last, SemanticsAction.tap);
    await tester.pump();
    await tester.pump();
    tester.semantics.performAction(voice, SemanticsAction.tap);
    await tester.pumpAndSettle();

    expect(cubits.glossaryRepository.glossary.packWithId('fallout')!.active, isTrue);
    expect(
      pack.first.evaluate().single.value,
      l10n.pipelineSocketLinked,
      reason: 'the translator hands its text on to the pack now',
    );

    // The switch on the card is a named control too, and switches the pack
    // off where it stands.
    tester.semantics.performAction(
      find.semantics.byLabel(l10n.pipelineGlossaryActive),
      SemanticsAction.tap,
    );
    await tester.pumpAndSettle();

    expect(cubits.glossaryRepository.glossary.packWithId('fallout')!.active, isFalse);
    expect(pack.first.evaluate().single.value, l10n.pipelineSocketLinked, reason: 'still in line');
    handle.dispose();
  });

  testWidgets('parts the field around a chosen card over a moment, not at once', (tester) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    // How hard the card holds the dots off as the field stands right now.
    double heldOff(String id) {
      final painter = tester
          .widgetList<CustomPaint>(
            find.descendant(of: find.byType(PipelineCanvas), matching: find.byType(CustomPaint)),
          )
          .map((paint) => paint.painter)
          .whereType<DotFieldPainter>()
          .first;
      return painter.fade.of(id, painter.picked.value);
    }

    expect(heldOff(PipelineNodeIds.recognition), 0, reason: 'nothing is chosen yet');

    cubits.graph.add(const PipelineNodeSelected(PipelineNodeIds.recognition));
    // Three frames: the one that answers the choice, the one the run starts
    // its clock on, and the one it has travelled over.
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    final started = heldOff(PipelineNodeIds.recognition);

    expect(started, greaterThan(0), reason: 'the field is on its way');
    expect(started, lessThan(1), reason: 'and not there yet');
    await tester.pumpAndSettle();
    expect(heldOff(PipelineNodeIds.recognition), 1);

    // Letting go closes it the same way rather than snapping shut.
    cubits.graph.add(const PipelineNodeSelected(null));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(heldOff(PipelineNodeIds.recognition), inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(heldOff(PipelineNodeIds.recognition), 0);
  });

  testWidgets('keeps the cards it drew, and draws again the one that changed', (tester) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    // The widget a node is drawn as, which is the same object while nothing
    // about that node has changed.
    Widget cardOf(String id) => tester.widget(find.byKey(ValueKey(id)));
    final whisper = cardOf(PipelineNodeIds.recognition);
    final source = cardOf(PipelineNodeIds.source);

    cubits.graph.add(const PipelineViewPanned(40, 25));
    await tester.pump();
    await tester.pump();

    expect(
      identical(cardOf(PipelineNodeIds.recognition), whisper),
      isTrue,
      reason: 'a pan moves the canvas under the cards and builds none of them',
    );

    cubits.graph.add(PipelineNodeMoved(PipelineNodeIds.source, 30, 0));
    await tester.pump();
    await tester.pump();

    expect(identical(cardOf(PipelineNodeIds.source), source), isFalse, reason: 'that one moved');
    expect(
      identical(cardOf(PipelineNodeIds.recognition), whisper),
      isTrue,
      reason: 'and the rest of the scheme stood still',
    );

    // What a card says is another matter: a change to it is drawn.
    expect(find.text('НЕ ПОДКЛЮЧЕНО'), findsOneWidget);
    cubits.graph.add(PipelineLinkCut(routeOf(cubits)));
    await tester.pump();
    await tester.pump();

    expect(identical(cardOf(PipelineNodeIds.recognition), whisper), isFalse);
    expect(find.text('НЕ ПОДКЛЮЧЕНО'), findsWidgets);
  });

  testWidgets('sees the panel of another node out before the next one in', (tester) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));

    cubits.graph.add(const PipelineNodeSelected(PipelineNodeIds.source));
    await tester.pumpAndSettle();
    expect(find.byType(PipelineInspector), findsOneWidget);

    cubits.graph.add(const PipelineNodeSelected(PipelineNodeIds.recognition));
    await tester.pump();
    await tester.pump();

    // Two panels stand in the tree while the one let go of leaves and the
    // one clicked arrives: keyed by the node, another node is another panel
    // rather than the same one handed new words.
    expect(find.byType(PipelineInspector), findsNWidgets(2));

    await tester.pumpAndSettle();
    expect(find.byType(PipelineInspector), findsOneWidget);
  });

  testWidgets('drops a link on a card rather than on its socket', (tester) async {
    // Aiming at a dot six pixels across is needless when the card has one
    // socket the link could go into: let go anywhere on it and that socket
    // catches the link.
    final cubits = await pumpGraph(
      tester,
      const Size(1500, 950),
      settings: const AppSettings(captureRouted: false),
    );

    final gesture = await tester.startGesture(sourcePort(tester), kind: PointerDeviceKind.mouse);
    // Past the slop, then onto the title of Whisper -- the far side of the
    // card from the socket that answers, which sits on its left edge.
    await gesture.moveBy(const Offset(8, 8));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.text('Whisper')));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    await tester.pump();

    expect(cubits.settings.state.settings.captureRouted, isTrue);
  });

  testWidgets('leaves a card alone when nothing on it takes the link', (tester) async {
    // The output has one socket and it carries audio of the finished
    // dubbing: the game's sound has no business in it, and the card says so
    // rather than swallowing the link.
    final cubits = await pumpGraph(
      tester,
      const Size(1500, 950),
      settings: const AppSettings(captureRouted: false),
    );

    final gesture = await tester.startGesture(sourcePort(tester), kind: PointerDeviceKind.mouse);
    await gesture.moveBy(const Offset(8, 8));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.text('Поток')));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    await tester.pump();

    expect(cubits.settings.state.settings.captureRouted, isFalse);
  });

  testWidgets('holds the grab target to one size on screen at any zoom', (tester) async {
    // A scheme fitted into a small window is drawn small, but the pointer is
    // the size it always was: the boxes that pick a link up are measured on
    // the screen rather than on the canvas, or a dot six pixels across
    // cannot be taken hold of at all.
    final wide = await pumpGraph(tester, const Size(1500, 950));
    final atWide = ports(tester);
    final wideZoom = wide.graph.state.layout.view.zoom;

    final narrow = await pumpGraph(tester, const Size(960, 640));
    final atNarrow = ports(tester);
    final narrowZoom = narrow.graph.state.layout.view.zoom;

    expect(atWide, isNotEmpty);
    expect(atNarrow.length, atWide.length);
    expect(narrowZoom, lessThan(wideZoom), reason: 'the smaller window fits the scheme smaller');

    for (final rect in [...atWide, ...atNarrow]) {
      expect(rect.width, closeTo(NodeMetrics.grabReach * 2, 0.01));
    }
    for (final (index, rect) in atNarrow.indexed) {
      expect(
        rect.height,
        lessThanOrEqualTo(NodeMetrics.rowHeight * narrowZoom + 0.01),
        reason: 'port $index must not cover the socket under it',
      );
      expect(rect.height, greaterThan(0));
      expect(
        rect.height,
        lessThanOrEqualTo(atWide[index].height + 0.01),
        reason: 'the row it sits in is drawn smaller too',
      );
    }
  });

  testWidgets('selects every node it is clicked on, near or far', (tester) async {
    // A child drawn outside its parent is painted but not hit, and the nodes
    // are laid out well past the width of the window: «Сведение» and «Поток»
    // could be seen and dragged and never clicked, while the four before
    // them answered. The canvas lays a box of its own under them for this.
    final cubits = await pumpGraph(tester, const Size(1500, 950));

    const titles = {
      'Оригинальный поток': PipelineNodeIds.source,
      'Whisper': PipelineNodeIds.recognition,
      'Marian': PipelineNodeIds.translation,
      'Реплики': PipelineNodeIds.voice,
      'Сведение': PipelineNodeIds.mix,
      'Поток': PipelineNodeIds.output,
    };
    for (final entry in titles.entries) {
      for (final kind in [PointerDeviceKind.touch, PointerDeviceKind.mouse]) {
        cubits.graph.add(const PipelineNodeSelected(null));
        await tester.pumpAndSettle();

        await tester.tap(find.text(entry.key).first, kind: kind);
        await tester.pumpAndSettle();

        expect(cubits.graph.state.selected, entry.value, reason: '${entry.key} by $kind');
      }
    }
  });

  testWidgets('keeps a dragged node under the pointer', (tester) async {
    final cubits = await pumpGraph(tester, const Size(1500, 950));
    final zoom = cubits.graph.state.layout.view.zoom;
    final card = find.text('Marian');

    final gesture = await tester.startGesture(
      tester.getCenter(card.first),
      kind: PointerDeviceKind.mouse,
    );
    // Past the slop first, so what is measured below is drag and nothing else.
    await gesture.moveBy(const Offset(8, 8));
    await tester.pump();
    final from = tester.getCenter(card.first);
    final before = cubits.graph.state.graph.node(PipelineNodeIds.translation)!.position;

    await gesture.moveBy(const Offset(120, 60));
    await tester.pump();

    final after = cubits.graph.state.graph.node(PipelineNodeIds.translation)!.position;
    final moved = tester.getCenter(card.first) - from;
    await gesture.up();

    // The card goes exactly as far as the pointer, whatever the canvas is
    // scaled to. Measured against the drag's own delta it ran ahead: that is
    // reported in the card's coordinates, and the card moves out from under
    // the pointer as it goes, so every step was measured against a card that
    // had already answered the one before it.
    expect(moved.dx, closeTo(120, 0.5), reason: 'the pointer moved 120 across');
    expect(moved.dy, closeTo(60, 0.5), reason: 'and 60 down');
    // Which is that distance in the coordinates the scheme is laid out in.
    expect(after.x - before.x, closeTo(120 / zoom, 0.5));
    expect(after.y - before.y, closeTo(60 / zoom, 0.5));
  });
}
