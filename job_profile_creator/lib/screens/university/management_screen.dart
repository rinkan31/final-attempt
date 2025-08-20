import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class ManagementScreen extends StatelessWidget {
  const ManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Management', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuickActions(),
            const SizedBox(height: 24),
            _buildStudentManagement(),
            const SizedBox(height: 24),
            _buildCompanyManagement(),
            const SizedBox(height: 24),
            _buildEventManagement(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.plus, size: 24),
                const SizedBox(height: 8),
                Text('Add Student', style: AppTextStyles.heading3),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.building, size: 24),
                const SizedBox(height: 8),
                Text('Add Company', style: AppTextStyles.heading3),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStudentManagement() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Student Management', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildActionButton(
            FontAwesomeIcons.userGraduate,
            'View All Students',
            'Manage student profiles and records',
            () {
              // TODO: Implement view students functionality
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.fileImport,
            'Import Students',
            'Bulk import student data',
            () {
              // TODO: Implement import functionality
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.chartBar,
            'Generate Reports',
            'Create student performance reports',
            () {
              // TODO: Implement report generation
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCompanyManagement() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Company Management', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildActionButton(
            FontAwesomeIcons.buildingUser,
            'View Companies',
            'Manage company profiles and jobs',
            () {
              // TODO: Implement view companies functionality
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.handshake,
            'Manage Partnerships',
            'Handle company partnerships',
            () {
              // TODO: Implement partnerships management
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.fileContract,
            'View Agreements',
            'Review and manage agreements',
            () {
              // TODO: Implement agreements management
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEventManagement() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Event Management', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildActionButton(
            FontAwesomeIcons.calendar,
            'Schedule Events',
            'Plan campus drives and workshops',
            () {
              // TODO: Implement event scheduling
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.bullhorn,
            'Announcements',
            'Create and manage announcements',
            () {
              // TODO: Implement announcements management
            },
          ),
          _buildActionButton(
            FontAwesomeIcons.clockRotateLeft,
            'Event History',
            'View past events and outcomes',
            () {
              // TODO: Implement event history view
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            FaIcon(icon, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.heading3),
                  Text(subtitle, style: AppTextStyles.caption),
                ],
              ),
            ),
            const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
          ],
        ),
      ),
    );
  }
}
