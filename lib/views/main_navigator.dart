import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../models/user_profile.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  // 1. Navigation State
  int _currentIndex = 0;

  // 2. Master App State (Top-Level Controller)
  final UserProfile _userProfile = UserProfile(name: "Osama");

  final List<Habit> _habits = [
    Habit(
      id: "1",
      title: "Complete 4 Daily Tasks",
      vector: HabitVector.work,
      streak: 5,
    ),
    Habit(
      id: "2",
      title: "100 Pushups & 10km Run",
      vector: HabitVector.gym,
      streak: 12,
    ),
    Habit(
      id: "3",
      title: "Morning Meditation & Prayer",
      vector: HabitVector.faith,
      streak: 7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // We will replace these placeholder containers with our real screens in upcoming tickets!
    final List<Widget> screens = [
      Center(child: Text("Home (The Hub) - Welcome, ${_userProfile.name}!")),
      const Center(child: Text("Work Screen")),
      const Center(child: Text("Gym Screen")),
      const Center(child: Text("Faith Screen")),
      const Center(child: Text("Profile Screen")),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work_outline_rounded),
            label: "Work",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_rounded),
            label: "Gym",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement_rounded),
            label: "Faith",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
