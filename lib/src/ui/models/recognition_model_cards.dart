// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/model_selection.dart';
import '../../domain/model_package.dart';
import 'bloc/downloads_bloc.dart';
import '../settings/bloc/settings_bloc.dart';
import 'model_card.dart';

/// The Whisper builds one card under another, for a window too narrow for
/// their chart; the card of the build in use is marked.
class RecognitionModelCards extends StatelessWidget {
  const RecognitionModelCards({
    super.key,
    required this.selection,
    required this.downloads,
    required this.running,
    this.optional = false,
  });

  final ModelSelection selection;
  final DownloadsState downloads;
  final bool running;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DownloadsBloc>();
    final settings = context.read<SettingsBloc>();
    final models = [
      for (final item in selection.recognitionModels)
        if (item.model.isGigaAm == optional) item,
      if (optional && selection.omniVoice != null) selection.omniVoice!,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final state in models) ...[
          const SizedBox(height: 12),
          ModelCard(
            key: ValueKey('model-${state.model.id}'),
            state: state,
            onRemove: running ? null : () => cubit.add(ModelRemoved(state)),
            onInstall: () => cubit.add(ModelInstallAsked(state)),
            onPause: () => cubit.add(DownloadPaused(state.model.id)),
            onCancel: () => cubit.add(DownloadCancelled(state.model.id)),
            stopping: downloads.isStopping(state.model.id),
            choosable: state.model.kind == ModelKind.recognition,
            selected: state.model.id == selection.recognition?.model.id,
            onSelect: running || !state.installed || state.model.kind != ModelKind.recognition
                ? null
                : () => settings.add(RecognitionModelChosen(state.model.id)),
          ),
        ],
      ],
    );
  }
}
