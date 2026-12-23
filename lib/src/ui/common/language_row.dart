// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

/// The two language pickers sit in different rows, so they are laid out
/// identically — same field width, same gap, same trailing width — to line up
/// exactly one under the other.
class LanguageRow extends StatelessWidget {
  const LanguageRow({
    super.key,
    required this.field,
    required this.action,
    this.fieldWidth = standardFieldWidth,
  });

  /// What the two rows of Live line up on.
  static const double standardFieldWidth = 210;

  /// Wide enough for the detected language to replace the toggle's label
  /// without being cut short.
  static const double actionWidth = 240;

  final Widget field;
  final Widget action;

  /// Wider where a row stands alone and what it offers is longer than a
  /// language's name -- the Screen page's "English → Russian".
  final double fieldWidth;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    // Both halves were fixed and the row refused to shrink, so a card
    // narrower than the two of them -- the screen page's controls beside
    // the subtitle frame -- was overflowed by whatever was missing. Given
    // less than they need, they go one under the other and take the width
    // there is.
    builder: (context, constraints) =>
        !constraints.hasBoundedWidth || constraints.maxWidth >= fieldWidth + 12 + actionWidth
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: fieldWidth, child: field),
              const SizedBox(width: 12),
              SizedBox(width: actionWidth, child: action),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [field, const SizedBox(height: 10), action],
          ),
  );
}
