// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:lore_dub/src/ui/graph/node_faces.dart';
import 'package:lore_dub/src/ui/graph/node_panel_theme.dart';
import 'package:lore_dub/src/ui/theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('the window carries the roles every widget of ours reads', () {
    final theme = AppTheme.light;

    expect(theme.extension<LoreDubColors>(), LoreDubColors.light);
    expect(theme.extension<LoreDubTextStyles>()?.moduleLabel.color, LoreDubColors.light.ink);
    // The three Material leaves out, which is why notes used to be written
    // where they stood.
    expect(theme.textTheme.bodySmall?.color, LoreDubColors.light.mutedInk);
    expect(theme.textTheme.labelSmall?.color, LoreDubColors.light.mutedInk);
    expect(theme.textTheme.titleSmall?.fontWeight, FontWeight.w600);
  });

  test('the node panel carries the same roles in that node face', () {
    final colors = buildLoreDubPanelTheme(NodeFaces.light.ends).extension<LoreDubColors>()!;

    expect(colors.ink, NodeFaces.light.ends.ink);
    expect(colors.mutedInk, NodeFaces.light.ends.muted);
    // A face has two greys where the window has three: the body is the
    // ground the panel stands on, and the sunk one is everything the
    // window would raise off it.
    expect(colors.canvas, NodeFaces.light.ends.body);
    expect(colors.panel, NodeFaces.light.ends.sunk);
    expect(colors.raised, NodeFaces.light.ends.sunk);
    expect(colors.strongOutline, NodeFaces.light.ends.rule);
    expect(colors.accent, NodeFaces.light.ends.chosen);
    expect(
      buildLoreDubPanelTheme(NodeFaces.light.ends)
          .extension<LoreDubTextStyles>()
          ?.monoCaption
          .color,
      NodeFaces.light.ends.muted,
      reason: 'a marking in the panel is said in that face, not the window\'s',
    );
  });

  test('a face is built once, not on every frame of a drag behind the panel', () {
    expect(
      identical(
        buildLoreDubPanelTheme(NodeFaces.light.cast),
        buildLoreDubPanelTheme(NodeFaces.light.cast),
      ),
      isTrue,
    );
    expect(
      identical(
        buildLoreDubPanelTheme(NodeFaces.light.cast),
        buildLoreDubPanelTheme(NodeFaces.light.plain),
      ),
      isFalse,
      reason: 'and each face keeps its own',
    );
  });

  test('the dark is the light turned over, and the accent is not', () {
    const light = LoreDubColors.light;
    const dark = LoreDubColors.dark;

    // What a line of text stands on and what it is written in swap ends.
    expect(dark.canvas, light.ink);
    expect(dark.ink, light.onDeep);
    // A dark surface is what contrasts with the ground, so on the ink it is
    // the pale one.
    expect(dark.deep, light.panel);
    expect(dark.onDeep, light.ink);
    // The accent is the same orange either way, so what is written on it
    // does not turn over with the rest.
    expect(dark.accent, light.accent);
    expect(dark.onAccent, light.onAccent);
    expect(dark.onAccentLight, light.onAccentLight);
    expect(dark.onAccentMuted, light.onAccentMuted);
    // Every role answers with something: a `copyWith` that forgot one would
    // leave the dark carrying a colour of the light.
    expect(dark, isNot(light));
  });

  test('the whole window comes in both', () {
    expect(AppTheme.dark.brightness, Brightness.dark);
    expect(AppTheme.dark.extension<LoreDubColors>(), LoreDubColors.dark);
    expect(AppTheme.dark.scaffoldBackgroundColor, LoreDubColors.dark.canvas);
    expect(AppTheme.dark.textTheme.bodyMedium?.color, LoreDubColors.dark.ink);
  });

  test('the roles travel between two faces rather than jumping', () {
    final half = LoreDubColors.light.lerp(
      LoreDubColors.light.copyWith(ink: const Color(0xFFFFFFFF)),
      0.5,
    );

    expect(half.ink, isNot(LoreDubColors.light.ink));
    expect(half.canvas, LoreDubColors.light.canvas);
  });
}
