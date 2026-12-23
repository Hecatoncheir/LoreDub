// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../domain/dubbing_preset.dart';
import '../../domain/compute_device.dart';
import 'preset_actions.dart';
import '../common/setting_card.dart';
import 'bloc/downloads_bloc.dart';

class PresetPicker extends StatefulWidget {
  const PresetPicker({
    super.key,
    required this.downloads,
    required this.running,
    required this.device,
  });

  final DownloadsState downloads;
  final bool running;
  final ComputeDevice device;

  @override
  State<PresetPicker> createState() => _PresetPickerState();
}

class _PresetPickerState extends State<PresetPicker> {
  ComputeDevice? selectedDevice;
  ComputeDevice get device =>
      selectedDevice ??
      (widget.device == ComputeDevice.cpu ? ComputeDevice.cpu : ComputeDevice.gpu);
  late DubbingPreset preset = widget.downloads.requestedPreset ?? DubbingPreset.recommended;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final downloads = widget.downloads;
    final busy = downloads.presetStatus == PresetStatus.installing;
    return BlocListener<DownloadsBloc, DownloadsState>(
      listenWhen: (previous, next) => previous.presetStatus != next.presetStatus,
      listener: (context, state) => _notify(context, state.presetStatus),
      child: SettingCard(
        title: l10n.presetTitle,
        subtitle: _deviceNote(l10n),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final item in DubbingPreset.values)
                  ChoiceChip(
                    key: ValueKey('preset-${item.name}'),
                    label: Text(_title(l10n, item)),
                    selected: item == preset,
                    onSelected: busy ? null : (_) => setState(() => preset = item),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(_note(l10n, preset)),
            const SizedBox(height: 12),
            PresetActions(
              preset: preset,
              downloads: downloads,
              device: device,
              running: widget.running,
              onDevice: (value) => setState(() => selectedDevice = value),
            ),
          ],
        ),
      ),
    );
  }

  String _deviceNote(AppLocalizations l10n) {
    if (device == ComputeDevice.cpu) return l10n.presetCpuNote;
    final hardware = widget.downloads.availability;
    if (hardware.supportsHardware(ComputeBackend.cuda)) return l10n.presetNote;
    if (preset == DubbingPreset.accurate &&
        hardware.isReady(ComputeStage.recognition, ComputeBackend.vulkan)) {
      return l10n.presetVulkanNote;
    }
    return l10n.presetNoGpu;
  }

  void _notify(BuildContext context, PresetStatus status) {
    final l10n = AppLocalizations.of(context);
    final message = switch (status) {
      PresetStatus.applied => l10n.presetApplied,
      PresetStatus.interrupted => l10n.presetInterrupted,
      PresetStatus.inUse => l10n.presetInUse,
      _ => null,
    };
    if (message != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }
}

String _title(AppLocalizations l10n, DubbingPreset preset) => switch (preset) {
  DubbingPreset.fast => l10n.presetFast,
  DubbingPreset.accurate => l10n.presetAccurate,
  DubbingPreset.characters => l10n.presetCharacters,
  DubbingPreset.gigaEdge => l10n.presetGigaEdge,
  DubbingPreset.lora => l10n.presetLora,
};

String _note(AppLocalizations l10n, DubbingPreset preset) => switch (preset) {
  DubbingPreset.fast => l10n.presetFastNote,
  DubbingPreset.accurate => l10n.presetAccurateNote,
  DubbingPreset.characters => l10n.presetCharactersNote,
  DubbingPreset.gigaEdge => l10n.presetGigaEdgeNote,
  DubbingPreset.lora => l10n.presetLoraNote,
};
