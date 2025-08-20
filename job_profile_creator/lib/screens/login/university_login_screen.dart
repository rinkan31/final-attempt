import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'base_login_screen.dart';

class UniversityLoginScreen extends StatelessWidget {
  const UniversityLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLoginScreen(
      title: 'University Login',
      subtitle: 'Sign in to manage student profiles and campus placements',
      icon: FontAwesomeIcons.graduationCap,
      onLogin: () {
        // TODO: Implement login logic
        Navigator.pushNamed(context, '/university/home');
      },
    );
  }
}
