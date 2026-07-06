enum HabitVector { work, gym, faith }

class Habit {
  Habit({
    required this.id,
    required this.title,
    required this.vector,
    this.streak = 0,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final HabitVector vector;
  
  int streak;
  bool isCompleted;
}
