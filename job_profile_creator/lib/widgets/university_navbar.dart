import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../theme/app_text_styles.dart';
import '../screens/university/home_screen.dart';
import '../screens/university/student_stats_screen.dart';
import '../screens/university/management_screen.dart';
import '../screens/university/profile_screen.dart';

class UniversityNavBar extends StatefulWidget {
  const UniversityNavBar({super.key});

  @override
  State<UniversityNavBar> createState() => _UniversityNavBarState();
}

class _UniversityNavBarState extends State<UniversityNavBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const UniversityHomeScreen(),
    const StudentStatsScreen(),
    const ManagementScreen(),
    const UniversityProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: AppTextStyles.bodyText,
        unselectedLabelStyle: AppTextStyles.caption,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.house),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.graduationCap),
            label: 'Students',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.gear),
            label: 'Management',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.user),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
