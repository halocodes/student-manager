import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/features/dashboard/dashboard_screen.dart';
import 'package:student_manager/features/profile/profile_screen.dart';
import 'package:student_manager/features/settings/setting_screen.dart';
import 'package:student_manager/features/class/students/screens/students_screen.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  int selectedIndex = 0;
  List<Widget> screens = [
    DashboardScreen(),
    StudentsScreen(),
    ProfileScreen(),
    SettingScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: IndexedStack(
      index: selectedIndex,
      children: screens,
    ),
    bottomNavigationBar: ClipRRect(
  borderRadius: const BorderRadius.vertical(
    top: Radius.circular(24),
  ),
  child: Container(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, -5),
        ),
      ],
    ),
    child: _bottomNavigationBar(),
  ),
),
    );
  }
BottomNavigationBar _bottomNavigationBar() {
  return BottomNavigationBar(
    onTap: (value) {
      setState(() {
        selectedIndex = value;
      });
    },
    type: BottomNavigationBarType.fixed,
    currentIndex: selectedIndex,

    backgroundColor: Theme.of(context).colorScheme.surface,

    elevation: 8,

    selectedItemColor: context.color.primary,
    unselectedItemColor: AppColors.textSecondary,

    selectedLabelStyle: const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),

    unselectedLabelStyle: const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),

    selectedIconTheme: const IconThemeData(
      size: 28,
    ),

    unselectedIconTheme: const IconThemeData(
      size: 24,
    ),

    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.dashboard_outlined),
        activeIcon: Icon(Icons.dashboard),
        label: 'Dashboard',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.people_outline),
        activeIcon: Icon(Icons.people),
        label: 'Students',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person_outline),
        activeIcon: Icon(Icons.person),
        label: 'Profile',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.settings_outlined),
        activeIcon: Icon(Icons.settings),
        label: 'Settings',
      ),
    ],
    
  );
}
}