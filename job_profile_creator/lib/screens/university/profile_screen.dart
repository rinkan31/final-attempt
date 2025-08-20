import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class UniversityProfileScreen extends StatelessWidget {
  const UniversityProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('University Profile', style: AppTextStyles.heading2),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.penToSquare),
            onPressed: () {
              // TODO: Implement edit profile functionality
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUniversityInfo(),
            const SizedBox(height: 24),
            _buildContactInfo(),
            const SizedBox(height: 24),
            _buildStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildUniversityInfo() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('University Information', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildInfoRow(
              FontAwesomeIcons.building, 'University Name', 'Tech University'),
          _buildInfoRow(FontAwesomeIcons.locationDot, 'Location',
              '123 Education St, City'),
          _buildInfoRow(
              FontAwesomeIcons.globe, 'Website', 'www.techuniversity.edu'),
        ],
      ),
    );
  }

  Widget _buildContactInfo() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Contact Information', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildInfoRow(
              FontAwesomeIcons.envelope, 'Email', 'contact@techuniversity.edu'),
          _buildInfoRow(FontAwesomeIcons.phone, 'Phone', '+1 (555) 123-4567'),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('University Stats', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildStatRow(
              FontAwesomeIcons.graduationCap, 'Total Students', '10,000'),
          _buildStatRow(FontAwesomeIcons.briefcase, 'Placement Rate', '95%'),
          _buildStatRow(FontAwesomeIcons.building, 'Partner Companies', '200+'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          FaIcon(icon, size: 16),
          const SizedBox(width: 12),
          Text('$label: ', style: AppTextStyles.bodyText),
          Text(value, style: AppTextStyles.bodyText),
        ],
      ),
    );
  }

  Widget _buildStatRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          FaIcon(icon, size: 16),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.bodyText),
          const Spacer(),
          Text(value, style: AppTextStyles.heading3),
        ],
      ),
    );
  }
}
