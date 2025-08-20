import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class StudentStatsScreen extends StatelessWidget {
  const StudentStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Statistics', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDepartmentStats(),
            const SizedBox(height: 24),
            _buildPlacementStats(),
            const SizedBox(height: 24),
            _buildSkillDistribution(),
            const SizedBox(height: 24),
            _buildTopCompanies(),
          ],
        ),
      ),
    );
  }

  Widget _buildDepartmentStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Department-wise Students', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildDepartmentRow('Computer Science', '450', Colors.blue),
          _buildDepartmentRow('Electronics', '380', Colors.green),
          _buildDepartmentRow('Mechanical', '320', Colors.orange),
          _buildDepartmentRow('Civil', '280', Colors.purple),
          _buildDepartmentRow('Chemical', '220', Colors.red),
        ],
      ),
    );
  }

  Widget _buildPlacementStats() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Placement Statistics', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildStatRow('Placed', '1,250', '75%'),
          _buildStatRow('In Process', '320', '19%'),
          _buildStatRow('Not Started', '100', '6%'),
        ],
      ),
    );
  }

  Widget _buildSkillDistribution() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Top Skills', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildSkillRow('Programming', '850'),
          _buildSkillRow('Data Analysis', '620'),
          _buildSkillRow('Web Development', '580'),
          _buildSkillRow('Machine Learning', '450'),
          _buildSkillRow('Cloud Computing', '380'),
        ],
      ),
    );
  }

  Widget _buildTopCompanies() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Top Recruiting Companies', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildCompanyRow('Tech Solutions Inc.', '45 students'),
          _buildCompanyRow('Global Systems', '38 students'),
          _buildCompanyRow('Innovation Labs', '32 students'),
          _buildCompanyRow('Future Corp', '28 students'),
        ],
      ),
    );
  }

  Widget _buildDepartmentRow(String department, String count, Color color) {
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
          Text(department, style: AppTextStyles.bodyText),
          const Spacer(),
          Text(count, style: AppTextStyles.heading3),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String count, String percentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: AppTextStyles.bodyText),
          ),
          Expanded(
            child: Text(count, style: AppTextStyles.heading3),
          ),
          Expanded(
            child: Text(percentage, style: AppTextStyles.heading3),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillRow(String skill, String count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const FaIcon(FontAwesomeIcons.code, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Text(skill, style: AppTextStyles.bodyText),
          ),
          Text(count, style: AppTextStyles.heading3),
        ],
      ),
    );
  }

  Widget _buildCompanyRow(String company, String count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const FaIcon(FontAwesomeIcons.building, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Text(company, style: AppTextStyles.bodyText),
          ),
          Text(count, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
