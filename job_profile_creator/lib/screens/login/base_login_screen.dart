import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';

class BaseLoginScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onLogin;
  final IconData icon;

  const BaseLoginScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onLogin,
    required this.icon,
  });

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
                  Icon(
                    icon,
                    size: 80,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 24),
                  Text(title, style: AppTextStyles.heading1),
                  const SizedBox(height: 16),
                  Text(subtitle, style: AppTextStyles.bodyText),
                  const SizedBox(height: 48),
                  _buildLoginForm(),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: onLogin,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 56),
                    ),
                    child: Text('Login', style: AppTextStyles.buttonText),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: Text(
                      'Back to Selection',
                      style: AppTextStyles.bodyText.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        TextField(
          style: AppTextStyles.bodyText,
          decoration: InputDecoration(
            labelText: 'Email',
            labelStyle: AppTextStyles.caption,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          style: AppTextStyles.bodyText,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Password',
            labelStyle: AppTextStyles.caption,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}
