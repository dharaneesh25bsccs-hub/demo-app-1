import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/mindfulness_session.dart';
import '../models/reminder_item.dart';
import '../models/user_preferences.dart';

/// Offline-first local persistence service backed by SharedPreferences.
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  List<MindfulnessSession> loadSessions() {
    final raw = _prefs.getString(AppConstants.sessionsStorageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map(
          (item) => MindfulnessSession.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  Future<void> saveSessions(List<MindfulnessSession> sessions) async {
    final encoded = jsonEncode(
      sessions.map((session) => session.toJson()).toList(),
    );
    await _prefs.setString(AppConstants.sessionsStorageKey, encoded);
  }

  List<ReminderItem> loadReminders() {
    final raw = _prefs.getString(AppConstants.remindersStorageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => ReminderItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveReminders(List<ReminderItem> reminders) async {
    final encoded = jsonEncode(
      reminders.map((reminder) => reminder.toJson()).toList(),
    );
    await _prefs.setString(AppConstants.remindersStorageKey, encoded);
  }

  UserPreferences loadPreferences() {
    final dailyGoal = _prefs.getInt(AppConstants.dailyGoalMinutesKey) ??
        AppConstants.defaultDailyGoalMinutes;
    final defaultDuration =
        _prefs.getInt(AppConstants.defaultDurationMinutesKey) ??
            AppConstants.defaultSessionDurationMinutes;
    final themeIndex = _prefs.getInt(AppConstants.themeModeKey);

    ThemeMode themeMode = ThemeMode.system;
    if (themeIndex != null &&
        themeIndex >= 0 &&
        themeIndex < ThemeMode.values.length) {
      themeMode = ThemeMode.values[themeIndex];
    }

    return UserPreferences(
      dailyGoalMinutes: dailyGoal,
      defaultDurationMinutes: defaultDuration,
      themeMode: themeMode,
    );
  }

  Future<void> saveDailyGoalMinutes(int minutes) async {
    await _prefs.setInt(AppConstants.dailyGoalMinutesKey, minutes);
  }

  Future<void> saveDefaultDurationMinutes(int minutes) async {
    await _prefs.setInt(AppConstants.defaultDurationMinutesKey, minutes);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setInt(AppConstants.themeModeKey, mode.index);
  }

  bool loadRememberMe() =>
      _prefs.getBool(AppConstants.rememberMeKey) ?? false;

  String loadRememberedEmail() =>
      _prefs.getString(AppConstants.rememberedEmailKey) ?? '';

  bool loadIsLoggedIn() =>
      _prefs.getBool(AppConstants.isLoggedInKey) ?? false;

  String loadUserEmail() =>
      _prefs.getString(AppConstants.userEmailKey) ?? '';

  String loadUserName() =>
      _prefs.getString(AppConstants.userNameKey) ?? '';

  Future<void> saveRememberedCredentials({
    required bool rememberMe,
    required String email,
  }) async {
    await _prefs.setBool(AppConstants.rememberMeKey, rememberMe);
    if (rememberMe) {
      await _prefs.setString(AppConstants.rememberedEmailKey, email.trim());
    } else {
      await _prefs.remove(AppConstants.rememberedEmailKey);
    }
  }

  Future<void> saveAuthSession({
    required bool isLoggedIn,
    required String email,
    required String name,
  }) async {
    await _prefs.setBool(AppConstants.isLoggedInKey, isLoggedIn);
    if (isLoggedIn) {
      await _prefs.setString(AppConstants.userEmailKey, email.trim());
      await _prefs.setString(AppConstants.userNameKey, name.trim());
    } else {
      await _prefs.remove(AppConstants.userEmailKey);
      await _prefs.remove(AppConstants.userNameKey);
    }
  }
}
