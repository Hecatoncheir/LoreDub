// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../data/repositories/system_repository.dart';
import '../../data/repositories/update_repository.dart';
import '../../domain/ollama.dart';
import '../shell/bloc/failure_cubit.dart';

class OllamaSetup extends StatefulWidget {
  const OllamaSetup({super.key});

  @override
  State<OllamaSetup> createState() => _OllamaSetupState();
}

class _OllamaSetupState extends State<OllamaSetup> {
  late Future<OllamaStatus> status = context.read<SystemRepository>().ollamaStatus();

  Future<void> _install() async {
    final platform = Platform.isLinux ? 'linux' : 'windows';
    try {
      await context.read<UpdateRepository>().openPage(
        Uri.https('ollama.com', '/download/$platform'),
      );
    } catch (error) {
      if (mounted) context.read<FailureCubit>().report(error);
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<OllamaStatus>(
    future: status,
    builder: (context, result) {
      final l10n = AppLocalizations.of(context);
      if (result.connectionState != ConnectionState.done) return const LinearProgressIndicator();
      final current = result.data ?? OllamaStatus.offline;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text(switch (current) {
            OllamaStatus.offline => l10n.ollamaOffline,
            OllamaStatus.missingModel => l10n.ollamaMissingModel,
            OllamaStatus.ready => l10n.ollamaReady,
          }),
          if (current != OllamaStatus.ready) ...[
            const SizedBox(height: 8),
            const SelectableText('ollama pull $gigaChatModel'),
            Wrap(
              children: [
                if (current == OllamaStatus.offline)
                  TextButton(onPressed: _install, child: Text(l10n.ollamaInstall)),
                TextButton(
                  onPressed: () =>
                      setState(() => status = context.read<SystemRepository>().ollamaStatus()),
                  child: Text(l10n.ollamaRetry),
                ),
              ],
            ),
          ],
        ],
      );
    },
  );
}
