import 'package:flutter/material.dart';
import 'package:solo_habit_leveling/theme/app_theme.dart';
import 'package:solo_habit_leveling/views/main_navigator.dart';

void main() {
  //firebase intialization
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const SoloHabitLeveling());
}

class SoloHabitLeveling extends StatelessWidget {
  const SoloHabitLeveling({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigator(),
    );
  }
}
