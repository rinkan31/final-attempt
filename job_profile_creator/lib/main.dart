import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'theme/dark_theme.dart';
import 'screens/login_screen.dart';
import 'screens/login/applicant_login_screen.dart';
import 'screens/login/recruiter_login_screen.dart';
import 'screens/login/university_login_screen.dart';
import 'screens/applicant/home_screen.dart';
import 'screens/applicant/dashboard_screen.dart';
import 'screens/applicant/profile_screen.dart';
import 'screens/applicant/job_details_screen.dart';
import 'screens/applicant/resume_builder_screen.dart';
import 'screens/applicant/internships_screen.dart';
import 'screens/recruiter/home_screen.dart';
import 'screens/recruiter/create_job_screen.dart';
import 'screens/recruiter/analytics_screen.dart';
import 'screens/recruiter/profile_screen.dart';
import 'screens/university/home_screen.dart';
import 'screens/university/student_stats_screen.dart';
import 'screens/university/management_screen.dart';
import 'screens/university/profile_screen.dart';
import 'screens/applicant/job_search_screen.dart';
import 'screens/applicant/notifications_screen.dart';
import 'widgets/applicant_navbar.dart';
import 'widgets/recruiter_navbar.dart';
import 'widgets/university_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Job Profile Creator',
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const LoginScreen()),
        GetPage(
            name: '/applicant/login', page: () => const ApplicantLoginScreen()),
        GetPage(
            name: '/recruiter/login', page: () => const RecruiterLoginScreen()),
        GetPage(
            name: '/university/login',
            page: () => const UniversityLoginScreen()),
        GetPage(name: '/applicant/home', page: () => const ApplicantNavBar()),
        GetPage(name: '/recruiter/home', page: () => const RecruiterNavBar()),
        GetPage(name: '/university/home', page: () => const UniversityNavBar()),
        GetPage(
            name: '/applicant/dashboard',
            page: () => const ApplicantDashboardScreen()),
        GetPage(
            name: '/applicant/job-search', page: () => const JobSearchScreen()),
        GetPage(
            name: '/applicant/notifications',
            page: () => const NotificationsScreen()),
        GetPage(
            name: '/applicant/profile',
            page: () => const ApplicantProfileScreen()),
        GetPage(
            name: '/applicant/job-details',
            page: () => const JobDetailsScreen()),
        GetPage(
            name: '/applicant/resume-builder',
            page: () => const ResumeBuilderScreen()),
        GetPage(
            name: '/applicant/internships',
            page: () => const InternshipsScreen()),
        GetPage(
            name: '/recruiter/create-job', page: () => const CreateJobScreen()),
        GetPage(
            name: '/recruiter/analytics',
            page: () => const RecruiterAnalyticsScreen()),
        GetPage(
            name: '/recruiter/profile',
            page: () => const RecruiterProfileScreen()),
        GetPage(
            name: '/university/student-stats',
            page: () => const StudentStatsScreen()),
        GetPage(
            name: '/university/management',
            page: () => const ManagementScreen()),
        GetPage(
            name: '/university/profile',
            page: () => const UniversityProfileScreen()),
      ],
      defaultTransition: Transition.fade,
      debugShowCheckedModeBanner: false,
    );
  }
}
