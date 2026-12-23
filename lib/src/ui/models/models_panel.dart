// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/model_package.dart';
import 'bloc/downloads_bloc.dart';
import '../common/bloc/session_bloc.dart';
import '../settings/bloc/settings_bloc.dart';
import '../common/dashboard_context.dart';
import 'language_pairs_section.dart';
import 'preset_picker.dart';
import '../../../l10n/app_localizations.dart';
import '../common/module_label.dart';
import 'recognition_model_cards.dart';
import 'recognition_models_section.dart';
import 'voice_converters_section.dart';

/// The Модели screen: the recognition builds, the languages a line can be
/// dubbed into, and the converter that carries a voice over.
///
/// It listens to the downloads whole -- a progress bar is what it draws --
/// and to the settings, which say what is chosen. Nothing can be swapped
/// while a session runs, so it listens to whether one does.
class ModelsPanel extends StatelessWidget {
  const ModelsPanel({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<DownloadsBloc, DownloadsState>(
    builder: (context, downloads) => BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, _) => BlocSelector<SessionBloc, SessionState, bool>(
        selector: (pipeline) => pipeline.running,
        builder: (context, running) => ListView(
          key: const ValueKey('modelsList'),
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
          children: [
            PresetPicker(
              downloads: downloads,
              running: running,
              device: context.selection.settings.computeDevice,
            ),
            const SizedBox(height: 22),
            RecognitionModelsSection(
              selection: context.selection,
              downloads: downloads,
              running: running,
            ),
            const SizedBox(height: 26),
            LanguagePairsSection(
              selection: context.selection,
              downloads: downloads,
              running: running,
            ),
            const SizedBox(height: 26),
            VoiceConvertersSection(
              selection: context.selection,
              downloads: downloads,
              running: running,
            ),
            const SizedBox(height: 26),
            ModuleLabel(number: '04', label: AppLocalizations.of(context).optionalModels),
            RecognitionModelCards(
              models: context.selection.ofKind(ModelKind.characterVoice),
              downloads: downloads,
              running: running,
            ),
          ],
        ),
      ),
    ),
  );
}
