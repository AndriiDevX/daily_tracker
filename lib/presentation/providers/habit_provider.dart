import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:daily_tracker/data/models/habit_model.dart';
import 'package:daily_tracker/data/repositories/habit_repository_impl.dart';
import 'package:daily_tracker/domain/habit_repository.dart';

final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  return HabitRepositoryImpl();
});

class HabitNotifier extends StateNotifier<List<Habit>> {
  final HabitRepository _repository;

  HabitNotifier(this._repository) : super([]) {
    _loadHabits();
  }
  Future<void> _loadHabits() async {
    state = await _repository.getHabits();
  }

  Future<void> addHabit(String title, String description) async {
    final newHabit = Habit(
      createdAt: DateTime.now(),
      streak: 0,
      completedDates: [],
      description: description,
      title: title,
      id: Uuid().v4(),
    );
    state = [...state, newHabit];
    await _repository.saveHabits(state);
  }

  Future<void> updateHabitCompletion(String id) async {
    final today = DateTime.now();

    state = state.map((habit) {
      if (habit.id == id) {
        List<DateTime> updatedDates = List.from(habit.completedDates);

        if (habit.isCompletedToday) {
          updatedDates.removeWhere(
            (d) =>
                d.year == today.year &&
                d.month == today.month &&
                d.day == today.day,
          );

          int newStreak = habit.streak > 0 ? habit.streak - 1 : 0;
          return habit.copyWith(
            completedDates: updatedDates,
            streak: newStreak,
          );
        } else {
          updatedDates.add(today);
          return habit.copyWith(
            completedDates: updatedDates,
            streak: habit.streak + 1,
          );
        }
      }
      return habit;
    }).toList();

    await _repository.saveHabits(state);
  }

  Future<void> deleteHabit(String id) async {
    state = state.where((habit) => habit.id != id).toList();
    await _repository.saveHabits(state);
  }
}

final habitProvider = StateNotifierProvider<HabitNotifier, List<Habit>>((ref) {
  final repository = ref.watch(habitRepositoryProvider);
  return HabitNotifier(repository);
});
