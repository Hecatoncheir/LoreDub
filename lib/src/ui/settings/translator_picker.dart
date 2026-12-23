// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/app_settings.dart';
import 'bloc/settings_bloc.dart';
import 'ollama_setup.dart';

class TranslatorPicker extends StatelessWidget {
  const TranslatorPicker({super.key, required this.settings, required this.running});

  final AppSettings settings;
  final bool running;

  void _select(BuildContext context, Translator value) {
    final next = settings.withTargetLanguage('ru').copyWith(translator: value);
    context.read<SettingsBloc>().add(SettingsChanged(next));
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Wrap(
        spacing: 8,
        children: [
          for (final translator in Translator.values)
            ChoiceChip(
              key: ValueKey('translator-${translator.name}'),
              label: Text(translator == Translator.marian ? 'Marian' : 'GigaChat 3.1'),
              selected: settings.targetLanguage == 'ru' && settings.translator == translator,
              onSelected: running ? null : (_) => _select(context, translator),
            ),
        ],
      ),
      if (settings.usesGigaChat) const OllamaSetup(),
    ],
  );
}
