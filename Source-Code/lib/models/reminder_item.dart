/// Represents a user-configured daily mindfulness reminder.
class ReminderItem {
  const ReminderItem({
    required this.id,
    required this.label,
    required this.hour,
    required this.minute,
    this.isEnabled = true,
  });

  final String id;
  final String label;
  final int hour;
  final int minute;
  final bool isEnabled;

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final mm = minute.toString().padLeft(2, '0');
    return '$displayHour:$mm $period';
  }

  ReminderItem copyWith({
    String? id,
    String? label,
    int? hour,
    int? minute,
    bool? isEnabled,
  }) {
    return ReminderItem(
      id: id ?? this.id,
      label: label ?? this.label,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'hour': hour,
      'minute': minute,
      'isEnabled': isEnabled,
    };
  }

  factory ReminderItem.fromJson(Map<String, dynamic> json) {
    return ReminderItem(
      id: json['id'] as String,
      label: json['label'] as String? ?? 'Mindful Break',
      hour: json['hour'] as int? ?? 8,
      minute: json['minute'] as int? ?? 0,
      isEnabled: json['isEnabled'] as bool? ?? true,
    );
  }
}
