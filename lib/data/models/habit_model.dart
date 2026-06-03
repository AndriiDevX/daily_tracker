class Habit {
  final String id;
  final String title;
  final String description;
  final List<DateTime> completedDates;
  final int streak;
  final DateTime createdAt;

  Habit({
    required this.createdAt,
    required this.streak,
    required this.completedDates,
    required this.description,
    required this.title,
    required this.id,
  });

  bool get isCompletedToday {
    if (completedDates.isEmpty) return false;
    final today = DateTime.now();
    final lastCompleted = completedDates.last;
    return lastCompleted.year == today.year &&
        lastCompleted.month == today.month &&
        lastCompleted.day == today.day;
  }

  Habit copyWith({
    String? id,
    String? title,
    String? description,
    List<DateTime>? completedDates,
    int? streak,
    DateTime? createdAt,
  }) {
    return Habit(
      createdAt: createdAt ?? this.createdAt,
      streak: streak ?? this.streak,
      completedDates: completedDates ?? this.completedDates,
      description: description ?? this.description,
      title: title ?? this.title,
      id: id ?? this.id,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'completedDates': completedDates.map((d) => d.toIso8601String()).toList(),
      'streak': streak,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      createdAt: DateTime.parse(json['createdAt']),
      streak: json['streak'],
      completedDates: (json['completedDates'] as List)
          .map((d) => DateTime.parse(d))
          .toList(),

      description: json['description'],
      title: json['title'],
      id: json['id'],
    );
  }
}
