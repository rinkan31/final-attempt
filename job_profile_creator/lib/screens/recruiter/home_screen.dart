import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class RecruiterHomeScreen extends StatelessWidget {
  const RecruiterHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recruiter Dashboard', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsSection(),
            const SizedBox(height: 24),
            _buildRecentApplications(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Row(
      children: [
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.briefcase, size: 24),
                const SizedBox(height: 8),
                Text('Active Jobs', style: AppTextStyles.heading3),
                Text('12', style: AppTextStyles.heading2),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CustomCard(
            child: Column(
              children: [
                const FaIcon(FontAwesomeIcons.users, size: 24),
                const SizedBox(height: 8),
                Text('Applicants', style: AppTextStyles.heading3),
                Text('45', style: AppTextStyles.heading2),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentApplications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent Applications', style: AppTextStyles.heading3),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: CustomCard(
                child: ListTile(
                  leading: const CircleAvatar(
                    child: FaIcon(FontAwesomeIcons.user),
                  ),
                  title: Text('John Doe', style: AppTextStyles.heading3),
                  subtitle:
                      Text('Software Developer', style: AppTextStyles.bodyText),
                  trailing: const FaIcon(FontAwesomeIcons.chevronRight),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
