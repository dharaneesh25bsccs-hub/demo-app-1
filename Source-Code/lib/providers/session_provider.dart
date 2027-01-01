import 'package:flutter/foundation.dart';

import '../models/mindfulness_session.dart';
import '../models/user_preferences.dart';
import '../services/storage_service.dart';
import '../utils/app_date_utils.dart';

/// Manages mindfulness sessions, daily goals, and local persistence.
class SessionProvider extends ChangeNotifier {
  SessionProvider(this._storage)
      : _sessions = _storage.loadSessions(),
        _preferences = _storage.loadPreferences();

  final StorageService _storage;
  final List<MindfulnessSession> _sessions;
  UserPreferences _preferences;

  List<MindfulnessSession> get sessions => List.unmodifiable(_sessions);
  UserPreferences get preferences => _preferences;

  int get todayMinutes {
    final now = DateTime.now();
    final totalSeconds = _sessions
        .where((s) => AppDateUtils.isSameDay(s.completedAt, now))
        .fold<int>(0, (sum, s) => sum + s.durationSeconds);
    return (totalSeconds / 60).floor();
  }

  int get totalMinutes {
    final totalSeconds =
        _sessions.fold<int>(0, (sum, s) => sum + s.durationSeconds);
    return (totalSeconds / 60).floor();
  }

  Future<void> addSession(MindfulnessSession session) async {
    _sessions.insert(0, session);
    notifyListeners();
    await _storage.saveSessions(_sessions);
  }

  Future<void> removeSession(String id) async {
    _sessions.removeWhere((session) => session.id == id);
    notifyListeners();
    await _storage.saveSessions(_sessions);
  }

  Future<void> updateDailyGoalMinutes(int minutes) async {
    _preferences = _preferences.copyWith(dailyGoalMinutes: minutes);
    notifyListeners();
    await _storage.saveDailyGoalMinutes(minutes);
  }

  Future<void> updateDefaultDurationMinutes(int minutes) async {
    _preferences = _preferences.copyWith(defaultDurationMinutes: minutes);
    notifyListeners();
    await _storage.saveDefaultDurationMinutes(minutes);
  }
}
