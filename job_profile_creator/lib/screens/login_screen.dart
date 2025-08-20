import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../theme/app_text_styles.dart';
import 'login/applicant_login_screen.dart';
import 'login/recruiter_login_screen.dart';
import 'login/university_login_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A1A), Color(0xFF000000)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Job Profile Creator', style: AppTextStyles.heading1)
                      .animate()
                      .fadeIn(duration: 500.ms)
                      .slideY(begin: -0.3, end: 0, duration: 500.ms),
                  const SizedBox(height: 48),
                  _buildLoginButton(
                    icon: FontAwesomeIcons.user,
                    text: 'Login as Job Applicant',
                    onTap: () => Get.to(() => const ApplicantLoginScreen()),
                  ),
                  const SizedBox(height: 16),
                  _buildLoginButton(
                    icon: FontAwesomeIcons.building,
                    text: 'Login as Recruiter',
                    onTap: () => Get.to(() => const RecruiterLoginScreen()),
                  ),
                  const SizedBox(height: 16),
                  _buildLoginButton(
                    icon: FontAwesomeIcons.graduationCap,
                    text: 'Login as University',
                    onTap: () => Get.to(() => const UniversityLoginScreen()),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(icon),
          const SizedBox(width: 12),
          Text(text, style: AppTextStyles.buttonText),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .slideX(begin: -0.3, end: 0, duration: 500.ms);
  }
}
