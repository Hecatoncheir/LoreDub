// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

class AdapterOptions extends StatelessWidget {
  const AdapterOptions({
    super.key,
    required this.ready,
    required this.hasClip,
    required this.onChange,
    required this.onImport,
    required this.onOpenVoice,
    required this.onLoRa,
  });

  final bool ready;
  final bool hasClip;
  final ValueChanged<String> onChange;
  final VoidCallback onImport;
  final VoidCallback onOpenVoice;
  final VoidCallback onLoRa;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.adapterNote),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton(onPressed: onOpenVoice, child: const Text('OpenVoice')),
            OutlinedButton(onPressed: ready ? onLoRa : null, child: Text(l10n.useAdapter)),
            OutlinedButton(onPressed: ready ? onImport : null, child: Text(l10n.importAdapter)),
          ],
        ),
        const SizedBox(height: 14),
        if (!ready)
          Text(l10n.adapterNeedsModel)
        else if (!hasClip)
          Text(l10n.charactersNoClip)
        else ...[
          Text(l10n.adapterTrainingNote),
          const SizedBox(height: 12),
          TextField(
            minLines: 2,
            maxLines: 5,
            decoration: InputDecoration(labelText: l10n.adapterTranscript),
            onChanged: onChange,
          ),
        ],
      ],
    );
  }
}
