// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:material_ui/material_ui.dart';

import '../../common/ease.dart';
import '../../common/focus_region.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../domain/compute_device.dart';
import '../../../domain/pipeline_graph.dart';
import '../../theme.dart';
import '../node_faces.dart';
import '../node_paint.dart';
import 'hover_region.dart';
import 'node_active_switch.dart';
import 'node_card_header.dart';
import 'node_card_summary.dart';
import 'node_labels.dart';
import 'node_port_rows.dart';
import 'pipeline_facts.dart';

/// One node, drawn as a card of the same family as the model tiles: a header
/// naming the stage, a row for each socket, and a line of what it is set to.
class NodeCard extends StatelessWidget {
  const NodeCard({
    super.key,
    required this.node,
    required this.facts,
    required this.availability,
    required this.selected,
    required this.onTap,
    required this.onGrab,
    required this.onDrag,
    required this.onDrop,
    this.onRemove,
    this.onSwitch,
  });

  final PipelineNode node;
  final PipelineFacts facts;
  final ComputeAvailability availability;
  final bool selected;
  final VoidCallback onTap;

  /// Where the pointer took hold, and where it has got to, both on the
  /// screen. Not the drag's own delta: that is reported in the card's own
  /// coordinates, and the card moves out from under the pointer as it is
  /// dragged, so every step would be measured against a card that had
  /// already answered the step before it.
  final void Function(Offset at) onGrab;
  final void Function(Offset at) onDrag;
  final VoidCallback onDrop;

  /// Takes the node off the canvas. Only a card or a pack has one: the
  /// stages of the pipeline are always drawn, bypassed or unrouted as they
  /// may be.
  final VoidCallback? onRemove;

  /// Switches the pack a glossary node draws on or off, or the character
  /// detection's listening, which only such nodes have.
  final ValueChanged<bool>? onSwitch;

  /// The card's face: the orange edge of a chosen card or of the one the
  /// keyboard has reached, and a shadow that lifts it when chosen or under
  /// the pointer.
  BoxDecoration _decoration(
    NodePaint paint,
    LoreDubColors colors, {
    required bool hovered,
    required bool focused,
  }) => BoxDecoration(
    color: paint.body,
    borderRadius: BorderRadius.circular(12),
    // A card the keyboard has reached wears the edge of a chosen one:
    // it is what the space bar will open, and nothing else on the
    // canvas says where the keyboard stands.
    border: Border.all(
      color: selected || focused ? paint.chosen : colors.outline,
      width: selected || focused ? 2 : 1,
    ),
    boxShadow: _shadow(colors, hovered: hovered),
  );

  /// Lifted higher when chosen than under the pointer, and not at all
  /// otherwise.
  List<BoxShadow>? _shadow(LoreDubColors colors, {required bool hovered}) {
    if (selected) {
      return [BoxShadow(color: colors.shadow, blurRadius: 18, offset: const Offset(0, 6))];
    }
    if (hovered) {
      return [BoxShadow(color: colors.shadow, blurRadius: 12, offset: const Offset(0, 4))];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final paint = NodeFaces.of(context).forNode(node);
    final labels = NodeLabels.of(l10n, node, facts, availability);
    // The card is a control, and used to be one to the pointer alone: it is
    // named now, says whether it is chosen, and opens on the space bar.
    return Semantics(
      button: true,
      selected: selected,
      label: labels.name,
      hint: l10n.pipelineNodeOpen,
      child: GestureDetector(
        onTap: onTap,
        onPanStart: (details) => onGrab(details.globalPosition),
        onPanUpdate: (details) => onDrag(details.globalPosition),
        onPanEnd: (_) => onDrop(),
        child: FocusRegion(
          onActivate: onTap,
          builder: (context, focused) => HoverRegion(
            cursor: SystemMouseCursors.grab,
            // A card cut out of the mix, standing under a route that has
            // been taken apart, or a pack switched off, goes dark rather than
            // blinking dark: what the player just did is worth following with
            // the eye.
            builder: (context, hovered) => AnimatedOpacity(
              duration: ease(context),
              curve: Curves.easeOut,
              opacity: node.unrouted || !node.active ? 0.55 : 1,
              child: AnimatedContainer(
                duration: ease(context),
                curve: Curves.easeOut,
                decoration: _decoration(paint, context.colors, hovered: hovered, focused: focused),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    NodeCardHeader(
                      node: node,
                      paint: paint,
                      title: labels.title,
                      onRemove: onRemove,
                    ),
                    NodePortRows(kind: node.kind, scheme: node.scheme, paint: paint),
                    Expanded(
                      child: NodeCardSummary(
                        paint: paint,
                        headline: labels.headline,
                        note: labels.note,
                        trailing: switch (onSwitch) {
                          final onChanged? => NodeActiveSwitch(
                            active: node.active,
                            onChanged: onChanged,
                            label: node.kind == PipelineNodeKind.detection
                                ? l10n.screenVoices
                                : l10n.pipelineGlossaryActive,
                          ),
                          null => null,
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
