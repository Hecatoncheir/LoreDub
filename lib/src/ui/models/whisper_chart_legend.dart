// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../theme.dart';
import 'whisper_chart_layout.dart';
import 'whisper_legend_item.dart';
import 'whisper_legend_swatch.dart';

/// What the four looks of a bar mean. Light, ticked, dark and filling are not
/// self-evident, and a player should not have to learn them by trying.
class WhisperChartLegend extends StatelessWidget {
  const WhisperChartLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: WhisperChartLayout.labelGutter),
      child: Wrap(
        spacing: 20,
        runSpacing: 8,
        children: [
          WhisperLegendItem(
            label: l10n.whisperLegendMissing,
            mark: WhisperLegendSwatch(
              fill: context.colors.accent,
              edge: context.colors.outline,
              icon: Icons.cloud_download_outlined,
            ),
          ),
          WhisperLegendItem(
            label: l10n.whisperLegendInstalled,
            mark: WhisperLegendSwatch(
              fill: context.colors.ink,
              edge: context.colors.outline,
              icon: Icons.cloud_done_outlined,
            ),
          ),
          WhisperLegendItem(
            label: l10n.whisperLegendSelected,
            mark: WhisperLegendSwatch(
              fill: context.colors.deep,
              edge: context.colors.accent,
            ),
          ),
          WhisperLegendItem(
            label: l10n.whisperLegendDownloading,
            mark: WhisperLegendSwatch(
              fill: context.colors.deep,
              edge: context.colors.accent,
              filled: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
