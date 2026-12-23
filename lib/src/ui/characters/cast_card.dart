// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../common/file_dialogs.dart';
import '../../../l10n/app_localizations.dart';
import '../../domain/character.dart';
import '../common/confirm_dialog.dart';
import 'character_tile.dart';
import 'voice_adapter_dialog.dart';
import 'character_tile_actions.dart';
import 'character_tile_model.dart';
import 'bloc/cast_bloc.dart';
import 'bloc/voice_capture_bloc.dart';
import '../../domain/model_selection.dart';
import '../common/dashboard_context.dart';

/// One card of the cast, wired to what can be done to it right now.
///
/// Which of its buttons work is the state's to say (`canPlayClip`,
/// `canPreview`, `recordActionFor`, `takesFiles`); this only hands the
/// answers to the tile and the presses back to the two blocs: what is done
/// to the card is the cast's, what is done with its voice the capture's.
class CastCard extends StatelessWidget {
  const CastCard({
    super.key,
    required this.character,
    required this.cast,
    required this.capture,
    required this.dubbing,
  });

  final Character character;
  final CastState cast;
  final VoiceCaptureState capture;

  /// A dubbing session holds the worker.
  final bool dubbing;

  Future<void> _export(BuildContext context) async {
    final cast = context.read<CastBloc>();
    final name = character.name.trim().isEmpty ? 'character' : character.name;
    final location = await context.read<FileDialogs>().saveJson('$name.json');
    if (location == null) return;
    cast.add(CastExported(location, [character]));
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cast = context.read<CastBloc>();
    final l10n = AppLocalizations.of(context);
    final confirmed = await confirmRemoval(
      context,
      title: l10n.charactersDeleteTitle,
      message: l10n.charactersDeleteMessage(character.name),
      cancelLabel: l10n.charactersDeleteCancel,
      confirmLabel: l10n.charactersDeleteConfirm,
    );
    if (confirmed) cast.add(CardRemoved(character.id));
  }

  /// The name of the card standing in for this one; a card deleted since
  /// leaves the substitution showing as nobody in particular.
  String? _readerName() {
    final reader = character.voicedBy;
    if (reader == null) return null;
    for (final other in cast.characters) {
      if (other.id == reader) return other.name;
    }
    return null;
  }

  CharacterTileModel _model(ModelSelection selection) {
    final id = character.id;
    return CharacterTileModel(
      character: character,
      recording: capture.isDoing(CardActivity.recording, id),
      heardSeconds: capture.heardSeconds,
      packNames: [
        for (final pack in cast.packs)
          if (pack.holds(id)) pack.name,
      ],
      packs: cast.packs,
      readerName: _readerName(),
      playing: capture.isDoing(CardActivity.playing, id),
      previewing: capture.isDoing(CardActivity.previewing, id),
      carriesTimbre: selection.clonesVoice,
      dubbing: dubbing,
      building: capture.isDoing(CardActivity.building, id),
      built: capture.built?.id == id ? capture.built?.voice : null,
    );
  }

  CharacterTileActions _actions(BuildContext context, ModelSelection selection) {
    final voices = context.read<VoiceCaptureBloc>();
    final id = character.id;
    final cards = context.read<CastBloc>();
    final canPreview = capture.canPreview(
      dubbing: dubbing,
      speechInstalled: selection.speaksSamples,
    );
    final takesFiles = capture.takesFiles(
      dubbing: dubbing,
      converterInstalled: selection.measuresVoices,
    );
    return CharacterTileActions(
      onRename: (name) => cards.add(CardRenamed(id, name)),
      onDelete: () => _confirmDelete(context),
      onVoice: !character.isReady || capture.busy.isNotEmpty || capture.running || dubbing
          ? null
          : () => showAdapterDialog(context, character),
      onRecord: switch (capture.recordActionFor(id)) {
        RecordAction.start => () => voices.add(RecordingStarted(id)),
        RecordAction.stop => () => voices.add(const RecordingStopped()),
        null => null,
      },
      onPlay: capture.canPlayClip(id) ? () => voices.add(ClipPlayed(id)) : null,
      onPreview: canPreview ? () => voices.add(SampleAsked(id)) : null,
      onStopSound: () => voices.add(const SoundStopped()),
      onExport: character.vector.isEmpty ? null : () => _export(context),
      onFilesDropped: takesFiles ? (paths) => voices.add(VoiceFilesDropped(id, paths)) : null,
      onFileInPack: (packId) => cards.add(CardPacked(packId, id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Read without subscribing, as the capture bloc's answers were before.
    final selection = context.selection;
    return CharacterTile(model: _model(selection), actions: _actions(context, selection));
  }
}
