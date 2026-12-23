// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../app_icons.dart';
import '../theme.dart';
import 'bloc/navigation_cubit.dart';

/// The sections along the foot of a window too narrow for the sidebar.
class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<NavigationCubit, NavigationState>(
    builder: (context, shell) => _build(context, shell.section),
  );

  Widget _build(BuildContext context, DashboardSection section) {
    final scheme = Theme.of(context).colorScheme;
    final screen = Theme.of(context).platform != TargetPlatform.linux;
    final sections = DashboardSection.values
        .where((value) => screen || value != DashboardSection.snapshot)
        .toList();
    return NavigationBar(
      height: 68,
      backgroundColor: context.colors.panel,
      indicatorColor: context.colors.accent,
      selectedIndex: sections.indexOf(section),
      onDestinationSelected: (index) =>
          context.read<NavigationCubit>().selectSection(sections[index]),
      destinations: [
        NavigationDestination(
          // The bar tints its font icons itself, which leaves the drawing
          // untouched, so it is handed the same two colours by hand.
          icon: LoreDubIcons.audioCapture(color: scheme.onSurfaceVariant),
          selectedIcon: LoreDubIcons.audioCapture(color: scheme.onSecondaryContainer),
          label: AppLocalizations.of(context).navLive,
        ),
        if (screen)
          NavigationDestination(
            icon: const Icon(Icons.highlight_alt_rounded),
            label: AppLocalizations.of(context).navSnapshot,
          ),
        NavigationDestination(
          icon: const Icon(Icons.groups_rounded),
          label: AppLocalizations.of(context).navCharacters,
        ),
        NavigationDestination(
          icon: const Icon(Icons.menu_book_rounded),
          label: AppLocalizations.of(context).navGlossary,
        ),
        NavigationDestination(
          icon: const Icon(Icons.memory_rounded),
          label: AppLocalizations.of(context).navModels,
        ),
        NavigationDestination(
          icon: const Icon(Icons.tune_rounded),
          label: AppLocalizations.of(context).navSettings,
        ),
      ],
    );
  }
}
