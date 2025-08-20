import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class UniversityHomeScreen extends StatelessWidget {
  const UniversityHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('University Dashboard', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewStats(),
            const SizedBox(height: 24),
            _buildPlacementStats(),
            const SizedBox(height: 24),
            _buildRecentActivities(),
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
                const FaIcon(FontAwesomeIcons.graduationCap, size: 24),
                const SizedBox(height: 8),
                Text('Total Students', style: AppTextStyles.heading3),
                Text('5,234', style: AppTextStyles.heading2),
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
                Text('Placed Students', style: AppTextStyles.heading3),
                Text('4,567', style: AppTextStyles.heading2),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlacementStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Placement Statistics', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildStatRow('Placement Rate', '87%', Colors.green),
          _buildStatRow('Average Package', '\$75,000', Colors.blue),
          _buildStatRow('Highest Package', '\$120,000', Colors.purple),
          _buildStatRow('Companies Visited', '45', Colors.orange),
        ],
      ),
    );
  }

  Widget _buildRecentActivities() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Activities', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildActivityItem(
            'Campus Drive',
            'Tech Solutions Inc. is conducting interviews',
            '2h ago',
          ),
          _buildActivityItem(
            'Placement Workshop',
            'Resume building workshop scheduled',
            '1d ago',
          ),
          _buildActivityItem(
            'New Job Postings',
            '3 new companies posted job openings',
            '2d ago',
          ),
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

  Widget _buildActivityItem(String title, String description, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FaIcon(FontAwesomeIcons.bell, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.heading3),
                Text(description, style: AppTextStyles.bodyText),
                const SizedBox(height: 4),
                Text(time, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
