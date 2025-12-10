import 'package:flutter/material.dart';

class Habit {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final List<DateTime> completedDates;
  final TimeOfDay? reminderTime;

  Habit({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.completedDates = const [],
    this.reminderTime,
  });

  int get currentStreak {
    if (completedDates.isEmpty) return 0;
    final sorted = completedDates.toList()..sort((a, b) => b.compareTo(a));
    int streak = 0;
    DateTime checkDate = DateTime.now();
    
    for (final date in sorted) {
      final dateOnly = DateTime(date.year, date.month, date.day);
      final checkOnly = DateTime(checkDate.year, checkDate.month, checkDate.day);
      
      if (dateOnly == checkOnly || dateOnly == checkOnly.subtract(const Duration(days: 1))) {
        streak++;
        checkDate = dateOnly;
      } else {
        break;
      }
    }
    return streak;
  }

  int get longestStreak {
    if (completedDates.isEmpty) return 0;
    final sorted = completedDates.toList()..sort();
    int longest = 1, current = 1;
    
    for (int i = 1; i < sorted.length; i++) {
      final diff = sorted[i].difference(sorted[i - 1]).inDays;
      if (diff == 1) {
        current++;
        longest = current > longest ? current : longest;
      } else if (diff > 1) {
        current = 1;
      }
    }
    return longest;
  }

  bool isCompletedToday() {
    final today = DateTime.now();
    return completedDates.any((d) => d.year == today.year && d.month == today.month && d.day == today.day);
  }

  bool isCompletedOn(DateTime date) {
    return completedDates.any((d) => d.year == date.year && d.month == date.month && d.day == date.day);
  }

  Habit copyWith({List<DateTime>? completedDates}) {
    return Habit(
      id: id, name: name, icon: icon, color: color,
      completedDates: completedDates ?? this.completedDates,
      reminderTime: reminderTime,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'icon': icon.codePoint, 'color': color.value,
    'completedDates': completedDates.map((d) => d.toIso8601String()).toList(),
  };

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    id: json['id'], name: json['name'],
    icon: IconData(json['icon'], fontFamily: 'MaterialIcons'),
    color: Color(json['color']),
    completedDates: (json['completedDates'] as List).map((d) => DateTime.parse(d)).toList(),
  );
}
