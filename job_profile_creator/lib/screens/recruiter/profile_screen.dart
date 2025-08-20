import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class RecruiterProfileScreen extends StatelessWidget {
  const RecruiterProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recruiter Profile', style: AppTextStyles.heading2),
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
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildCompanyInfo(),
            const SizedBox(height: 24),
            _buildContactInfo(),
            const SizedBox(height: 24),
            _buildStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Center(
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            child: FaIcon(FontAwesomeIcons.userTie, size: 40),
          ),
          const SizedBox(height: 16),
          Text('John Smith', style: AppTextStyles.heading2),
          Text('Senior Recruiter', style: AppTextStyles.bodyText),
        ],
      ),
    );
  }

  Widget _buildCompanyInfo() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Company Information', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildInfoRow(
              FontAwesomeIcons.building, 'Company', 'Tech Solutions Inc.'),
          _buildInfoRow(
              FontAwesomeIcons.locationDot, 'Location', 'New York, USA'),
          _buildInfoRow(
              FontAwesomeIcons.globe, 'Website', 'www.techsolutions.com'),
          _buildInfoRow(FontAwesomeIcons.industry, 'Industry', 'Technology'),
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
          _buildInfoRow(FontAwesomeIcons.envelope, 'Email',
              'john.smith@techsolutions.com'),
          _buildInfoRow(FontAwesomeIcons.phone, 'Phone', '+1 (555) 123-4567'),
          _buildInfoRow(FontAwesomeIcons.linkedin, 'LinkedIn',
              'linkedin.com/in/johnsmith'),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recruitment Stats', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildStatRow('Active Job Postings', '12'),
          _buildStatRow('Total Hires', '45'),
          _buildStatRow('Pending Applications', '78'),
          _buildStatRow('Success Rate', '92%'),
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
          Expanded(
            child: Text(value, style: AppTextStyles.bodyText),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyText),
          Text(value, style: AppTextStyles.heading3),
        ],
      ),
    );
  }
}
