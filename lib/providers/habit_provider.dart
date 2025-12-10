import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import '../models/habit.dart';

class HabitProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  bool _isDarkMode = false;

  List<Habit> get habits => _habits;
  bool get isDarkMode => _isDarkMode;

  int get totalCompletedToday => _habits.where((h) => h.isCompletedToday()).length;
  int get totalHabits => _habits.length;

  HabitProvider() {
    _loadHabits();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void addHabit(Habit habit) {
    _habits.add(habit);
    _saveHabits();
    notifyListeners();
  }

  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    _saveHabits();
    notifyListeners();
  }

  void toggleHabitCompletion(String id) {
    final index = _habits.indexWhere((h) => h.id == id);
    if (index == -1) return;

    final habit = _habits[index];
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);

    List<DateTime> newDates;
    if (habit.isCompletedToday()) {
      newDates = habit.completedDates.where((d) => 
        !(d.year == today.year && d.month == today.month && d.day == today.day)
      ).toList();
    } else {
      newDates = [...habit.completedDates, todayOnly];
    }

    _habits[index] = habit.copyWith(completedDates: newDates);
    _saveHabits();
    notifyListeners();
  }

  List<int> getWeeklyProgress(String habitId) {
    final habit = _habits.firstWhere((h) => h.id == habitId);
    final today = DateTime.now();
    return List.generate(7, (i) {
      final date = today.subtract(Duration(days: 6 - i));
      return habit.isCompletedOn(date) ? 1 : 0;
    });
  }

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/habits.json');
  }

  Future<void> _loadHabits() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonList = json.decode(contents);
        _habits = jsonList.map((j) => Habit.fromJson(j)).toList();
        notifyListeners();
      }
    } catch (e) {
      _habits = [];
    }
  }

  Future<void> _saveHabits() async {
    final file = await _localFile;
    final jsonList = _habits.map((h) => h.toJson()).toList();
    await file.writeAsString(json.encode(jsonList));
  }
}
