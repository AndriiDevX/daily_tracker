import 'package:daily_tracker/data/models/habit_model.dart';

abstract class HabitRepository {
  Future<List<Habit>> getHabits();
  Future<void> saveHabits(List<Habit> habits);
}
