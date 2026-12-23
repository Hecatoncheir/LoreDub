// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/character.dart';
import '../common/dashboard_context.dart';
import '../common/file_dialogs.dart';
import 'adapter_options.dart';
import 'bloc/voice_capture_bloc.dart';

Future<void> showAdapterDialog(BuildContext context, Character card) {
  final selection = context.selection;
  final voices = context.read<VoiceCaptureBloc>();
  final dialogs = context.read<FileDialogs>();
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => BlocProvider.value(
      value: voices,
      child: VoiceAdapterDialog(
        card: card,
        dialogs: dialogs,
        ready: selection.omniVoice?.installed == true && selection.settings.targetLanguage == 'ru',
      ),
    ),
  );
}

class VoiceAdapterDialog extends StatefulWidget {
  const VoiceAdapterDialog({
    super.key,
    required this.card,
    required this.ready,
    required this.dialogs,
  });

  final Character card;
  final bool ready;
  final FileDialogs dialogs;

  @override
  State<VoiceAdapterDialog> createState() => _VoiceAdapterDialogState();
}

class _VoiceAdapterDialogState extends State<VoiceAdapterDialog> {
  String transcript = '';

  void choose({bool lora = true, String? text, String? file}) =>
      context.read<VoiceCaptureBloc>().add(
        CharacterVoiceChosen(widget.card.id, lora: lora, transcript: text, importFrom: file),
      );

  Future<void> importAdapter() async {
    final path = await widget.dialogs.openAdapter();
    if (mounted && path != null) choose(file: path);
  }

  bool busy(VoiceCaptureState state) => state.isDoing(CardActivity.training, widget.card.id);

  void _listen() {
    final voices = context.read<VoiceCaptureBloc>();
    voices.add(voices.state.sounding ? const SoundStopped() : ClipPlayed(widget.card.id));
  }

  void _cancel() {
    final voices = context.read<VoiceCaptureBloc>();
    if (voices.state.sounding) voices.add(const SoundStopped());
    if (busy(voices.state)) {
      voices.add(const AdapterCancelled());
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<VoiceCaptureBloc, VoiceCaptureState>(
    listenWhen: (previous, next) => busy(previous) && !busy(next),
    listener: (context, _) => Navigator.pop(context),
    builder: (context, state) {
      final l10n = AppLocalizations.of(context);
      final active = busy(state);
      final hasClip = state.canPlay(widget.card.id);
      final canTrain = !active && widget.ready && hasClip;
      return PopScope(
        canPop: !active,
        child: AlertDialog(
          scrollable: true,
          title: Text('${widget.card.name} · ${widget.card.lora ? 'LoRA' : 'OpenVoice'}'),
          content: SizedBox(
            width: 500,
            child: active
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const LinearProgressIndicator(),
                      const SizedBox(height: 12),
                      Text('OmniVoice · ${state.adapterProgress}'),
                    ],
                  )
                : AdapterOptions(
                    ready: widget.ready,
                    hasClip: hasClip,
                    playing: state.sounding,
                    onListen: _listen,
                    onChange: (value) => setState(() => transcript = value.trim()),
                    onImport: importAdapter,
                    onOpenVoice: () => choose(lora: false),
                    onLoRa: () => choose(),
                  ),
          ),
          actions: [
            TextButton(
              onPressed: _cancel,
              child: Text(l10n.downloadCancel),
            ),
            if (canTrain)
              FilledButton(
                key: const ValueKey('startLoraTraining'),
                onPressed: transcript.isEmpty || state.sounding
                    ? null
                    : () => choose(text: transcript),
                child: Text(l10n.trainAdapter),
              ),
          ],
        ),
      );
    },
  );
}
