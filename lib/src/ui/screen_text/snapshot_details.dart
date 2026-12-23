// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/app_settings.dart';
import '../common/bloc/session_bloc.dart';
import '../language_names.dart';
import 'screen_source_picker.dart';
import 'snapshot_status_line.dart';
import 'screen_language_and_voice.dart';

/// The column of the screen's controls, with [game] -- the picker, and the
/// start button beside it where there is room -- standing in it.
class SnapshotDetails extends StatelessWidget {
  const SnapshotDetails({
    super.key,
    required this.settings,
    required this.pipeline,
    required this.game,
  });

  final AppSettings settings;
  final SessionState pipeline;
  final Widget game;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final voice = spokenLanguageName(l10n, settings.targetLanguage);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScreenSourcePicker(settings: settings, locked: pipeline.running),
        const SizedBox(height: 14),
        game,
        const SizedBox(height: 14),
        const ScreenLanguageAndVoice(),
        const SizedBox(height: 10),
        Text(
          settings.readsWholeScreen ? l10n.screenWholeNote(voice) : l10n.snapshotNote(voice),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SnapshotStatusLine(pipeline: pipeline, settings: settings),
      ],
    );
  }
}
