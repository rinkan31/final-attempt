import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/custom_bottom_nav.dart';

class ApplicantHomeScreen extends StatefulWidget {
  const ApplicantHomeScreen({super.key});

  @override
  State<ApplicantHomeScreen> createState() => _ApplicantHomeScreenState();
}

class _ApplicantHomeScreenState extends State<ApplicantHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome Rinkan Mohapatra', style: AppTextStyles.heading2),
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
            Text('Recommended Jobs', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            _buildJobCard(
              company: 'Tech Solutions Inc.',
              position: 'Senior Flutter Developer',
              location: 'Remote',
              salary: '\$80,000 - \$100,000',
            ),
            const SizedBox(height: 12),
            _buildJobCard(
              company: 'Digital Innovations',
              position: 'Mobile App Developer',
              location: 'New York, NY',
              salary: '\$90,000 - \$120,000',
            ),
            const SizedBox(height: 12),
            _buildJobCard(
              company: 'Future Tech',
              position: 'Full Stack Developer',
              location: 'San Francisco, CA',
              salary: '\$100,000 - \$130,000',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobCard({
    required String company,
    required String position,
    required String location,
    required String salary,
  }) {
    return CustomCard(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(company, style: AppTextStyles.heading3),
          const SizedBox(height: 8),
          Text(position, style: AppTextStyles.bodyText),
          const SizedBox(height: 8),
          Row(
            children: [
              const FaIcon(FontAwesomeIcons.locationDot, size: 14),
              const SizedBox(width: 4),
              Text(location, style: AppTextStyles.caption),
              const SizedBox(width: 16),
              const FaIcon(FontAwesomeIcons.dollarSign, size: 14),
              const SizedBox(width: 4),
              Text(salary, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
