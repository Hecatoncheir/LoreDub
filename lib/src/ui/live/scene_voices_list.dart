// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/character.dart';
import '../../domain/pipeline_state.dart';
import '../speaker_names.dart';
import 'scene_voice_row.dart';
import '../characters/bloc/cast_bloc.dart';

/// Every voice the session has heard, each named as the cast knows it and
/// with who reads it now.
class SceneVoicesList extends StatelessWidget {
  const SceneVoicesList({super.key, required this.speakers});

  final List<SceneSpeaker> speakers;

  @override
  Widget build(BuildContext context) => BlocSelector<CastBloc, CastState, List<Character>>(
    selector: (characters) => characters.characters,
    builder: (context, characters) {
      final l10n = AppLocalizations.of(context);
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
        // The card grows with this list and scrolls inside itself once
        // it has grown as far as it may.
        shrinkWrap: true,
        children: [
          Text(
            characters.isEmpty
                ? l10n.sceneVoiceNoCharacters
                : '${l10n.sceneVoicesNote} ${l10n.voicesOnTheGraph}',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 6),
          for (final speaker in speakers)
            SceneVoiceRow(
              speaker: speaker,
              name: speakerName(l10n, speaker.key, characters),
              readsAs: replacementName(speaker.key, characters),
            ),
        ],
      );
    },
  );
}
