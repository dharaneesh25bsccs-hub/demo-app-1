/// Represents a single completed mindfulness session.
class MindfulnessSession {
  const MindfulnessSession({
    required this.id,
    required this.category,
    required this.durationSeconds,
    required this.completedAt,
    this.note = '',
  });

  final String id;
  final String category;
  final int durationSeconds;
  final DateTime completedAt;
  final String note;

  int get durationMinutes => (durationSeconds / 60).round();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'durationSeconds': durationSeconds,
      'completedAt': completedAt.toIso8601String(),
      'note': note,
    };
  }

  factory MindfulnessSession.fromJson(Map<String, dynamic> json) {
    return MindfulnessSession(
      id: json['id'] as String,
      category: json['category'] as String? ?? 'Breathing',
      durationSeconds: json['durationSeconds'] as int? ?? 0,
      completedAt: DateTime.parse(json['completedAt'] as String),
      note: json['note'] as String? ?? '',
    );
  }
}
