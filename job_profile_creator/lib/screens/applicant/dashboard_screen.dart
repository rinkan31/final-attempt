import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/custom_bottom_nav.dart';

class ApplicantDashboardScreen extends StatefulWidget {
  const ApplicantDashboardScreen({super.key});

  @override
  State<ApplicantDashboardScreen> createState() =>
      _ApplicantDashboardScreenState();
}

class _ApplicantDashboardScreenState extends State<ApplicantDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard', style: AppTextStyles.heading2),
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
            Text('Your Statistics', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildStatCard(
              icon: FontAwesomeIcons.paperPlane,
              title: 'Applications Sent',
              value: '12',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildStatCard(
              icon: FontAwesomeIcons.calendarCheck,
              title: 'Interviews',
              value: '3',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildStatCard(
              icon: FontAwesomeIcons.bookmark,
              title: 'Saved Jobs',
              value: '8',
              color: Colors.orange,
            ),
            const SizedBox(height: 24),
            Text('Recent Activity', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildActivityCard(
              title: 'Application Submitted',
              company: 'Tech Solutions Inc.',
              time: '2 hours ago',
            ),
            const SizedBox(height: 12),
            _buildActivityCard(
              title: 'Interview Scheduled',
              company: 'Digital Innovations',
              time: '1 day ago',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return CustomCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FaIcon(icon, color: color),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.bodyText),
              const SizedBox(height: 4),
              Text(value, style: AppTextStyles.heading2.copyWith(color: color)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard({
    required String title,
    required String company,
    required String time,
  }) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.bodyText),
          const SizedBox(height: 4),
          Text(company, style: AppTextStyles.heading3),
          const SizedBox(height: 4),
          Text(time, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
