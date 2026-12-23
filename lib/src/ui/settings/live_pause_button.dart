// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/pipeline_state.dart';
import '../common/bloc/session_bloc.dart';

class LivePauseButton extends StatelessWidget {
  const LivePauseButton({super.key});

  @override
  Widget build(BuildContext context) => BlocSelector<SessionBloc, SessionState, PipelineStatus?>(
    selector: (session) => session.liveUp ? session.status : null,
    builder: (context, status) {
      if (status == null) return const SizedBox.shrink();
      final paused = status == PipelineStatus.paused;
      final l10n = AppLocalizations.of(context);
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: FilledButton.icon(
          key: const ValueKey('settingsPause'),
          onPressed: () => context.read<SessionBloc>().add(const PauseToggled()),
          icon: Icon(paused ? Icons.play_arrow_rounded : Icons.pause_rounded),
          label: Text(paused ? l10n.resumeDubbing : l10n.pauseDubbing),
        ),
      );
    },
  );
}
