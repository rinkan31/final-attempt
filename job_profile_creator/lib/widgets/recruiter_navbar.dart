import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../theme/app_text_styles.dart';
import '../screens/recruiter/home_screen.dart';
import '../screens/recruiter/create_job_screen.dart';
import '../screens/recruiter/analytics_screen.dart';
import '../screens/recruiter/profile_screen.dart';

class RecruiterNavBar extends StatefulWidget {
  const RecruiterNavBar({super.key});

  @override
  State<RecruiterNavBar> createState() => _RecruiterNavBarState();
}

class _RecruiterNavBarState extends State<RecruiterNavBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const RecruiterHomeScreen(),
    const CreateJobScreen(),
    const RecruiterAnalyticsScreen(),
    const RecruiterProfileScreen(),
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
            icon: FaIcon(FontAwesomeIcons.plus),
            label: 'Create Job',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.chartLine),
            label: 'Analytics',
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
