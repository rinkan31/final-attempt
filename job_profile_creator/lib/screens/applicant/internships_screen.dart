import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/custom_card.dart';

class InternshipsScreen extends StatelessWidget {
  const InternshipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Internships', style: AppTextStyles.heading2),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Software Development Intern',
                      style: AppTextStyles.heading3),
                  const SizedBox(height: 8),
                  Text('Tech Solutions Inc.', style: AppTextStyles.bodyText),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const FaIcon(FontAwesomeIcons.locationDot, size: 16),
                      const SizedBox(width: 8),
                      Text('Remote', style: AppTextStyles.bodyText),
                      const SizedBox(width: 24),
                      const FaIcon(FontAwesomeIcons.clock, size: 16),
                      const SizedBox(width: 8),
                      Text('3 months', style: AppTextStyles.bodyText),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement apply functionality
                    },
                    child: Text('Apply Now', style: AppTextStyles.buttonText),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
