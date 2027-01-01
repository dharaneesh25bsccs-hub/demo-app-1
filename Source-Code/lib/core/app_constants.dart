/// App-wide constants and SharedPreferences storage keys.
abstract final class AppConstants {
  static const String appName = 'MindfulMinutes';

  // Storage keys
  static const String sessionsStorageKey = 'mm_sessions_v1';
  static const String remindersStorageKey = 'mm_reminders_v1';
  static const String dailyGoalMinutesKey = 'mm_daily_goal_minutes_v1';
  static const String defaultDurationMinutesKey = 'mm_default_duration_minutes_v1';
  static const String themeModeKey = 'mm_theme_mode_v1';
  static const String rememberMeKey = 'mm_remember_me_v1';
  static const String rememberedEmailKey = 'mm_remembered_email_v1';
  static const String isLoggedInKey = 'mm_is_logged_in_v1';
  static const String userEmailKey = 'mm_user_email_v1';
  static const String userNameKey = 'mm_user_name_v1';

  // Defaults
  static const int defaultDailyGoalMinutes = 15;
  static const int defaultSessionDurationMinutes = 5;
  static const List<int> quickDurationPresets = [3, 5, 10, 15, 20, 30];
  static const List<int> dailyGoalPresets = [5, 10, 15, 20, 30, 45, 60];
}
