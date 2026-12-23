// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import 'bloc/settings_bloc.dart';

class LinuxPauseKey extends StatelessWidget {
  const LinuxPauseKey({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final busy = context.select((SettingsBloc bloc) => bloc.state.configuringPauseKey);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.linuxPauseNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          key: const ValueKey('linuxPauseKey'),
          onPressed: busy
              ? null
              : () => context.read<SettingsBloc>().add(ConfigurePauseKey(l10n.hotkeyTogglePause)),
          icon: const Icon(Icons.keyboard_rounded),
          label: Text(l10n.configurePauseKey),
        ),
      ],
    );
  }
}
