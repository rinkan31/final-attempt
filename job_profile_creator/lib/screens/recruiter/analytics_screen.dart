import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class RecruiterAnalyticsScreen extends StatelessWidget {
  const RecruiterAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analytics', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewStats(),
            const SizedBox(height: 24),
            _buildApplicationStats(),
            const SizedBox(height: 24),
            _buildTopPositions(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewStats() {
    return Row(
      children: [
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.users, size: 24),
                const SizedBox(height: 8),
                Text('Total Applicants', style: AppTextStyles.heading3),
                Text('1,234', style: AppTextStyles.heading2),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.briefcase, size: 24),
                const SizedBox(height: 8),
                Text('Open Positions', style: AppTextStyles.heading3),
                Text('45', style: AppTextStyles.heading2),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildApplicationStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Application Status', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildStatRow('Pending Review', '45', Colors.orange),
          _buildStatRow('Shortlisted', '28', Colors.blue),
          _buildStatRow('Interviewed', '15', Colors.purple),
          _buildStatRow('Hired', '8', Colors.green),
          _buildStatRow('Rejected', '12', Colors.red),
        ],
      ),
    );
  }

  Widget _buildTopPositions() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Most Applied Positions', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildPositionRow('Software Developer', '45 applications'),
          _buildPositionRow('UI/UX Designer', '32 applications'),
          _buildPositionRow('Product Manager', '28 applications'),
          _buildPositionRow('Data Analyst', '25 applications'),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.bodyText),
          const Spacer(),
          Text(value, style: AppTextStyles.heading3),
        ],
      ),
    );
  }

  Widget _buildPositionRow(String position, String applications) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const FaIcon(FontAwesomeIcons.briefcase, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Text(position, style: AppTextStyles.bodyText),
          ),
          Text(applications, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
