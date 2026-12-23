// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/model_package.dart';
import 'bloc/downloads_bloc.dart';
import '../settings/bloc/settings_bloc.dart';
import 'model_card.dart';

/// Карточки моделей с отметкой выбранного распознавателя.
class RecognitionModelCards extends StatelessWidget {
  const RecognitionModelCards({
    super.key,
    required this.models,
    required this.downloads,
    required this.running,
    this.selectedId,
  });

  final List<ModelInstallState> models;
  final DownloadsState downloads;
  final bool running;
  final String? selectedId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DownloadsBloc>();
    final settings = context.read<SettingsBloc>();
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
            selected: state.model.id == selectedId,
            onSelect: running || !state.installed || state.model.kind != ModelKind.recognition
                ? null
                : () => settings.add(RecognitionModelChosen(state.model.id)),
          ),
        ],
      ],
    );
  }
}
