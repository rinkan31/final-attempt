import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../theme/app_text_styles.dart';

// ✅ Importing actual screen files
import '../screens/applicant/home_screen.dart';
import '../screens/applicant/dashboard_screen.dart';
import '../screens/applicant/job_search_screen.dart';
import '../screens/applicant/notifications_screen.dart';
import '../screens/applicant/internships_screen.dart';
import '../screens/applicant/resume_builder_screen.dart';
import '../screens/applicant/profile_screen.dart';

class ApplicantNavBar extends StatefulWidget {
  const ApplicantNavBar({super.key});

  @override
  State<ApplicantNavBar> createState() => _ApplicantNavBarState();
}

class _ApplicantNavBarState extends State<ApplicantNavBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ApplicantHomeScreen(), // 0
    const ApplicantDashboardScreen(), // 1
    const JobSearchScreen(), // 2
    const NotificationsScreen(), // 3
    const InternshipsScreen(), // 4
    const ResumeBuilderScreen(), // 5
    const ApplicantProfileScreen(), // 6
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
            icon: FaIcon(FontAwesomeIcons.chartLine),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.magnifyingGlass),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.bell),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.briefcase),
            label: 'Internships',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.fileLines),
            label: 'Resume',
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
