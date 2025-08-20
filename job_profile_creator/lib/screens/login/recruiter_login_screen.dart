import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'base_login_screen.dart';

class RecruiterLoginScreen extends StatelessWidget {
  const RecruiterLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLoginScreen(
      title: 'Recruiter Login',
      subtitle: 'Sign in to manage job postings and applicants',
      icon: FontAwesomeIcons.building,
      onLogin: () {
        // TODO: Implement login logic
        Navigator.pushNamed(context, '/recruiter/home');
      },
    );
  }
}
