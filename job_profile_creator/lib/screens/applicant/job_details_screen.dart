import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Job Details', style: AppTextStyles.heading2),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.bookmark),
            onPressed: () {
              // TODO: Implement save job functionality
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildJobHeader(),
            const SizedBox(height: 24),
            _buildJobDescription(),
            const SizedBox(height: 24),
            _buildRequirements(),
            const SizedBox(height: 24),
            _buildBenefits(),
            const SizedBox(height: 32),
            _buildApplyButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildJobHeader() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Senior Flutter Developer', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Text('Tech Solutions Inc.', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          Row(
            children: [
              const FaIcon(FontAwesomeIcons.locationDot, size: 16),
              const SizedBox(width: 8),
              Text('Remote', style: AppTextStyles.bodyText),
              const SizedBox(width: 24),
              const FaIcon(FontAwesomeIcons.dollarSign, size: 16),
              const SizedBox(width: 8),
              Text('\$80,000 - \$100,000', style: AppTextStyles.bodyText),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const FaIcon(FontAwesomeIcons.briefcase, size: 16),
              const SizedBox(width: 8),
              Text('Full-time', style: AppTextStyles.bodyText),
              const SizedBox(width: 24),
              const FaIcon(FontAwesomeIcons.clock, size: 16),
              const SizedBox(width: 8),
              Text('Posted 2 days ago', style: AppTextStyles.bodyText),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildJobDescription() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Job Description', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          Text(
            'We are looking for a Senior Flutter Developer to join our team. '
            'You will be responsible for developing and maintaining our mobile applications '
            'using Flutter framework.',
            style: AppTextStyles.bodyText,
          ),
        ],
      ),
    );
  }

  Widget _buildRequirements() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Requirements', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildRequirementItem('5+ years of experience in mobile development'),
          _buildRequirementItem('Strong knowledge of Flutter and Dart'),
          _buildRequirementItem('Experience with state management solutions'),
          _buildRequirementItem('Familiarity with RESTful APIs'),
          _buildRequirementItem('Experience with Git version control'),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FaIcon(FontAwesomeIcons.check, size: 16, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: AppTextStyles.bodyText),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefits() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Benefits', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildBenefitItem('Competitive salary'),
          _buildBenefitItem('Health insurance'),
          _buildBenefitItem('Remote work options'),
          _buildBenefitItem('Professional development'),
          _buildBenefitItem('Flexible working hours'),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FaIcon(FontAwesomeIcons.gift, size: 16, color: Colors.blue),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: AppTextStyles.bodyText),
          ),
        ],
      ),
    );
  }

  Widget _buildApplyButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Implement apply functionality
          Get.snackbar(
            'Application Submitted',
            'Your application has been submitted successfully',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text('Apply Now', style: AppTextStyles.buttonText),
      ),
    );
  }
}
