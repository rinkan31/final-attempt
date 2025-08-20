import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/custom_bottom_nav.dart';

class ApplicantProfileScreen extends StatefulWidget {
  const ApplicantProfileScreen({super.key});

  @override
  State<ApplicantProfileScreen> createState() => _ApplicantProfileScreenState();
}

class _ApplicantProfileScreenState extends State<ApplicantProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: AppTextStyles.heading2),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.rightFromBracket),
            onPressed: () => Get.offAllNamed('/'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            Text('Personal Information', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildInfoCard(
              icon: FontAwesomeIcons.user,
              title: 'Full Name',
              value: 'Rinkan Mohapatra',
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: FontAwesomeIcons.envelope,
              title: 'Email',
              value: 'rinkan@example.com',
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: FontAwesomeIcons.phone,
              title: 'Phone',
              value: '+1 (555) 123-4567',
            ),
            const SizedBox(height: 24),
            Text('Skills', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildSkillsCard(),
            const SizedBox(height: 24),
            Text('Education', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildEducationCard(),
            const SizedBox(height: 24),
            Text('Experience', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildExperienceCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return CustomCard(
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(
              'assets/images/profile_placeholder.png',
            ),
          ),
          const SizedBox(height: 16),
          Text('Rinkan Mohapatra', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Text('Senior Flutter Developer', style: AppTextStyles.bodyText),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return CustomCard(
      child: Row(
        children: [
          FaIcon(icon, color: Colors.white70),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.caption),
              const SizedBox(height: 4),
              Text(value, style: AppTextStyles.bodyText),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Technical Skills', style: AppTextStyles.bodyText),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildSkillChip('Flutter'),
              _buildSkillChip('Dart'),
              _buildSkillChip('Firebase'),
              _buildSkillChip('REST API'),
              _buildSkillChip('Git'),
              _buildSkillChip('UI/UX'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.blue.withOpacity(0.2),
      labelStyle: AppTextStyles.caption,
    );
  }

  Widget _buildEducationCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Biju Patnaik University of Technology',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: 8),
          Text(
            'Bachelor of Technology in Computer Science',
            style: AppTextStyles.bodyText,
          ),
          const SizedBox(height: 4),
          Text('2018 - 2022', style: AppTextStyles.caption),
        ],
      ),
    );
  }

  Widget _buildExperienceCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Senior Flutter Developer', style: AppTextStyles.heading3),
          const SizedBox(height: 8),
          Text('Tech Solutions Inc.', style: AppTextStyles.bodyText),
          const SizedBox(height: 4),
          Text('2022 - Present', style: AppTextStyles.caption),
          const SizedBox(height: 8),
          Text(
            '• Developed and maintained multiple Flutter applications\n'
            '• Implemented clean architecture and state management\n'
            '• Collaborated with cross-functional teams',
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}
