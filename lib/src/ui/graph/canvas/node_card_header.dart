// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../../common/ease.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../domain/pipeline_graph.dart';
import '../../theme.dart';
import '../node_paint.dart';
import 'node_metrics.dart';

/// The head of a node card: its icon and name, the cross that takes a card
/// of the cast off the canvas, and the word for a stage the route no longer
/// reaches or a pack switched off.
class NodeCardHeader extends StatelessWidget {
  const NodeCardHeader({
    super.key,
    required this.node,
    required this.paint,
    required this.title,
    required this.onRemove,
  });

  final PipelineNode node;
  final NodePaint paint;
  final String title;
  final VoidCallback? onRemove;

  /// Why the node does nothing, when it does not: nothing reaches it, or the
  /// pack it draws is switched off.
  String? _idle(AppLocalizations l10n) => switch (node) {
    PipelineNode(unrouted: true) => l10n.pipelineUnrouted,
    PipelineNode(active: false) => l10n.pipelineGlossaryInactive,
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedContainer(
      duration: ease(context),
      curve: Curves.easeOut,
      height: NodeMetrics.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: paint.header,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
        border: Border(bottom: BorderSide(color: paint.rule)),
      ),
      child: Row(
        children: [
          Icon(nodeIcon(node.kind), size: 18, color: paint.ink),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: paint.ink),
            ),
          ),
          if (onRemove case final remove?)
            // On the card itself rather than only in the panel: a card is put
            // on the canvas by hand and taken off the same way.
            SizedBox.square(
              dimension: LoreDubTargets.cross,
              child: IconButton(
                padding: EdgeInsets.zero,
                iconSize: 16,
                tooltip: l10n.pipelineRemoveNode,
                color: paint.muted,
                icon: const Icon(Icons.close_rounded),
                onPressed: remove,
              ),
            ),
          if (_idle(l10n) case final idle?)
            Text(
              idle.toUpperCase(),
              style: TextStyle(
                fontFamily: LoreDubFonts.mono,
                fontSize: 8,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: paint.muted,
              ),
            ),
        ],
      ),
    );
  }
}
