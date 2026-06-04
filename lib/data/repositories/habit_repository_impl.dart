import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:daily_tracker/data/models/habit_model.dart';
import 'package:daily_tracker/domain/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  static const String _storageKey = 'saved_habits';

  @override
  Future<List<Habit>> getHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final String? habitsJson = prefs.getString(_storageKey);

    if (habitsJson == null) return [];

    try {
      final List<dynamic> decodedList = jsonDecode(habitsJson);
      return decodedList.map((item) => Habit.fromJson(item)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList = habits
        .map((h) => h.toJson())
        .toList();
    final String encodedData = jsonEncode(jsonList);

    await prefs.setString(_storageKey, encodedData);
  }
}
