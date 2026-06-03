import 'package:daily_tracker/presentation/providers/habit_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HabitScreen extends ConsumerStatefulWidget{
  const HabitScreen({super.key});

  @override
  ConsumerState<HabitScreen> createState() => _HabitScreen();
}

class _HabitScreen extends ConsumerState<HabitScreen>{
 final titleController = TextEditingController();
 final descController = TextEditingController();

 @override
 void dispose(){
  titleController.dispose();
  descController.dispose();
  super.dispose();
 }
  @override
  Widget build(BuildContext context){

    final habits = ref.watch(habitProvider);
    return  Scaffold(
     appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'DAILY_TRACKER',
          style: TextStyle(
            fontFamily: 'monospace',
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 20,
          ),
        ),
      ),
      body: Center(child: Text('Habit Screen'),),
    );
  }
}