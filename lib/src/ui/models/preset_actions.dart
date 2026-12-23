// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/compute_device.dart';
import '../../domain/dubbing_preset.dart';
import '../compute_names.dart';
import 'bloc/downloads_bloc.dart';

class PresetActions extends StatelessWidget {
  const PresetActions({
    super.key,
    required this.downloads,
    required this.running,
    required this.preset,
    required this.device,
    required this.onDevice,
  });

  final DownloadsState downloads;
  final bool running;
  final DubbingPreset preset;
  final ComputeDevice device;
  final ValueChanged<ComputeDevice> onDevice;

  @override
  Widget build(BuildContext context) {
    final busy = downloads.presetStatus == PresetStatus.installing;
    final needed = preset.packages.toSet().difference(downloads.installedModelIds);
    final missing = downloads.models.where((item) => needed.contains(item.model.id));
    final runtimes = downloads.presetRuntimes(preset, device);
    final modelsSize = missing.fold(0, (total, row) => total + row.model.downloadBytes);
    final bytes = runtimes.fold(modelsSize, (size, row) => size + row.package.approximateBytes);
    final disabled =
        busy ||
        running ||
        missing.length != needed.length ||
        missing.any((row) => row.arriving) ||
        runtimes.any((row) => row.arriving);
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SegmentedButton<ComputeDevice>(
          key: const ValueKey('presetDevice'),
          segments: const [
            ButtonSegment(value: ComputeDevice.gpu, label: Text('GPU')),
            ButtonSegment(value: ComputeDevice.cpu, label: Text('CPU')),
          ],
          selected: {device},
          onSelectionChanged: busy || running ? null : (values) => onDevice(values.first),
        ),
        FilledButton.icon(
          key: const ValueKey('applyPreset'),
          onPressed: disabled
              ? null
              : () => context.read<DownloadsBloc>().add(PresetRequested(preset, device: device)),
          icon: Icon(bytes == 0 ? Icons.check_rounded : Icons.download_rounded),
          label: Text(_action(AppLocalizations.of(context), busy, bytes)),
        ),
      ],
    );
  }

  String _action(AppLocalizations l10n, bool busy, int bytes) {
    if (!busy) {
      if (bytes == 0) return l10n.presetApply;
      return '${l10n.presetDownload} · ${formatPackageSize(l10n, bytes)}';
    }
    final runtimes = downloads.presetRuntimes(preset, device);
    if (runtimes.any((row) => row.arriving)) return '${l10n.presetInstalling} CUDA';
    final packages = preset.packages;
    final current = downloads.models
        .where((row) => row.arriving && packages.contains(row.model.id))
        .firstOrNull;
    if (current == null) return l10n.presetInstalling;
    final index = packages.indexOf(current.model.id) + 1;
    final percent = ((current.progress ?? 0) * 100).round();
    return '${l10n.presetInstalling} $index/${packages.length} · $percent%';
  }
}
