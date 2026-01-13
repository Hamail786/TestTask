import 'package:flutter/material.dart';
import 'package:testtask/features/presentation/views/home/home_view.dart';
import 'package:testtask/features/presentation/views/mood/mood_view.dart';
import 'package:testtask/features/presentation/views/task/task_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testtask/gen/assets.gen.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  int _currentIndex = 0;

  // Define your different screens here
  final List<Widget> _screens = [
    const HomeView(), // Home/Tasks screen (from previous code)
    const TaskView(), // Custom calendar screen
     MoodView(),
    const SizedBox(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // Render the selected screen
      bottomNavigationBar: BottomNavigationBar(
        type:
            BottomNavigationBarType.fixed, // Ensures even spacing for 3+ items
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.white,
        unselectedItemColor: Color(0xff66667E),

        elevation: 8, // Subtle shadow for depth
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.nutrition,
              fit: BoxFit.scaleDown,
              color: Color(0xff66667E),
            ),
            activeIcon: SvgPicture.asset(
              Assets.icons.nutrition,
              fit: BoxFit.scaleDown,
              color: Colors.white,
            ),
            label: 'Nutrition',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.plan,
              fit: BoxFit.scaleDown,
              color: Color(0xff66667E),
            ),
            activeIcon: SvgPicture.asset(
              Assets.icons.nutrition,
              fit: BoxFit.scaleDown,
              color: Colors.white,
            ),
            label: 'Plan',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.mood,
              fit: BoxFit.scaleDown,
              color: Color(0xff66667E),
            ),
            activeIcon: SvgPicture.asset(
              Assets.icons.nutrition,
              fit: BoxFit.scaleDown,
              color: Colors.white,
            ),
            label: 'Mood',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.icons.profile,
              fit: BoxFit.scaleDown,
              color: Color(0xff66667E),
            ),
            activeIcon: SvgPicture.asset(
              Assets.icons.profile,
              fit: BoxFit.scaleDown,
              color: Colors.white,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
