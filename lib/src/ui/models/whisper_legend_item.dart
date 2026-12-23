// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// One entry of the chart's legend: a small bar and what it means.
class WhisperLegendItem extends StatelessWidget {
  const WhisperLegendItem({super.key, required this.mark, required this.label});

  final Widget mark;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      mark,
      const SizedBox(width: 6),
      Text(
        label,
        style: context.textStyles.monoCaption,
      ),
    ],
  );
}
