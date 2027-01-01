import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

/// Persisted user preferences for MindfulMinutes.
class UserPreferences {
  const UserPreferences({
    this.dailyGoalMinutes = AppConstants.defaultDailyGoalMinutes,
    this.defaultDurationMinutes = AppConstants.defaultSessionDurationMinutes,
    this.themeMode = ThemeMode.system,
  });

  final int dailyGoalMinutes;
  final int defaultDurationMinutes;
  final ThemeMode themeMode;

  UserPreferences copyWith({
    int? dailyGoalMinutes,
    int? defaultDurationMinutes,
    ThemeMode? themeMode,
  }) {
    return UserPreferences(
      dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
      defaultDurationMinutes:
          defaultDurationMinutes ?? this.defaultDurationMinutes,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
