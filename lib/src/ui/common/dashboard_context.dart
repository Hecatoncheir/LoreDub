// Copyright (c) 2026 LoreDub contributors.
// SPDX-License-Identifier: MIT

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/settings_repository.dart';
import '../../domain/app_settings.dart';
import '../../domain/model_selection.dart';
import '../models/bloc/downloads_bloc.dart';
import '../shell/dashboard_providers.dart';

/// What the dashboard's widgets read off the cubits [DashboardProviders] provides
/// and that no one cubit owns.
extension DashboardContext on BuildContext {
  /// Репозиторий уже знает о правке, даже если Bloc ещё обрабатывает событие.
  AppSettings get currentSettings => read<SettingsRepository>().settings;

  /// What the settings and the installed packages together decided, read
  /// without subscribing: whoever draws it listens to both for itself.
  ModelSelection get selection => ModelSelection(
    models: read<DownloadsBloc>().state.models,
    settings: currentSettings,
  );
}

/// A `buildWhen` that lets a [BlocBuilder] through only when [part] of the
/// state changes, compared as a value: a widget that draws a field or two of
/// a state names them here, and a download ticking or a phrase arriving
/// leaves it alone.
BlocBuilderCondition<S> whenChanged<S>(Object? Function(S state) part) =>
    (previous, current) => part(previous) != part(current);
