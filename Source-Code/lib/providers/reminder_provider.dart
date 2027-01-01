import 'package:flutter/foundation.dart';

import '../models/reminder_item.dart';
import '../services/storage_service.dart';

/// Manages daily mindfulness reminders with offline-first persistence.
class ReminderProvider extends ChangeNotifier {
  ReminderProvider(this._storage) : _reminders = _storage.loadReminders();

  final StorageService _storage;
  final List<ReminderItem> _reminders;

  List<ReminderItem> get reminders => List.unmodifiable(_reminders);

  Future<void> addReminder({
    required String label,
    required int hour,
    required int minute,
  }) async {
    final trimmed = label.trim();
    final reminder = ReminderItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      label: trimmed.isEmpty ? 'Mindful Break' : trimmed,
      hour: hour,
      minute: minute,
      isEnabled: true,
    );
    _reminders.add(reminder);
    _sortReminders();
    notifyListeners();
    await _storage.saveReminders(_reminders);
  }

  Future<void> toggleReminder(String id, bool isEnabled) async {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index == -1) {
      return;
    }
    _reminders[index] = _reminders[index].copyWith(isEnabled: isEnabled);
    notifyListeners();
    await _storage.saveReminders(_reminders);
  }

  Future<void> removeReminder(String id) async {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
    await _storage.saveReminders(_reminders);
  }

  void _sortReminders() {
    _reminders.sort((a, b) {
      final hourCompare = a.hour.compareTo(b.hour);
      if (hourCompare != 0) {
        return hourCompare;
      }
      return a.minute.compareTo(b.minute);
    });
  }
}
