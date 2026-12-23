// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/app_settings.dart';
import 'bloc/settings_bloc.dart';

class RussianSpeechPicker extends StatelessWidget {
  const RussianSpeechPicker({super.key, required this.settings, required this.running});

  final AppSettings settings;
  final bool running;

  void _select(BuildContext context, RussianSpeech value) {
    if (settings.russianSpeech == value) return;
    final next = settings.copyWith(
      russianSpeech: value,
      voice: settings.targetLanguage == 'ru' ? '' : settings.voice,
    );
    context.read<SettingsBloc>().add(SettingsChanged(next));
  }

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    children: [
      for (final engine in RussianSpeech.values)
        ChoiceChip(
          key: ValueKey('russianSpeech-${engine.name}'),
          label: Text(engine == RussianSpeech.vosk ? 'Vosk' : 'GigaEdge TTS + WeSpeaker'),
          selected: settings.russianSpeech == engine,
          onSelected: running ? null : (_) => _select(context, engine),
        ),
    ],
  );
}
