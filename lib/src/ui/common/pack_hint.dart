// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

/// What an empty pack says in place of what it holds.
class PackHint extends StatelessWidget {
  const PackHint({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 6, 4, 8),
    child: Text(text, style: Theme.of(context).textTheme.labelSmall),
  );
}
