// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/app_settings.dart';
import '../common/labeled_switch.dart';
import '../common/setting_card.dart';
import 'bloc/settings_bloc.dart';
import 'hotkey_row.dart';
import 'linux_pause_key.dart';
import 'live_pause_button.dart';

/// Управление «Эфиром» из настроек и из игры.
class HotkeysCard extends StatelessWidget {
  const HotkeysCard({super.key, required this.settings, required this.running});

  final AppSettings settings;

  /// A session holds the combinations it registered, so they wait for it.
  final bool running;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final linux = Theme.of(context).platform == TargetPlatform.linux;
    return SettingCard(
      title: l10n.settingsHotkeys,
      subtitle: l10n.startPausedNote,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LabeledSwitch(
            switchKey: const ValueKey('startPaused'),
            value: settings.startPaused,
            label: l10n.startPaused,
            onChanged: running
                ? null
                : (value) => context.read<SettingsBloc>().add(
                    SettingsChanged(settings.copyWith(startPaused: value)),
                  ),
          ),
          const LivePauseButton(),
          const SizedBox(height: 12),
          if (linux)
            const LinuxPauseKey()
          else ...[
            Text(l10n.hotkeysNote, style: Theme.of(context).textTheme.bodySmall),
            for (final action in HotkeyAction.values) ...[
              const SizedBox(height: 10),
              HotkeyRow(action: action, settings: settings, enabled: !running),
            ],
          ],
        ],
      ),
    );
  }
}
