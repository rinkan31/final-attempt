import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../theme/app_text_styles.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(
                  index % 2 == 0
                      ? FontAwesomeIcons.bell
                      : FontAwesomeIcons.check,
                  color: Colors.white,
                ),
              ),
              title: Text(
                index % 2 == 0
                    ? 'New job matches your profile'
                    : 'Application status updated',
                style: AppTextStyles.bodyMedium,
              ),
              subtitle: Text(
                '2 hours ago',
                style: AppTextStyles.bodySmall,
              ),
              trailing: IconButton(
                icon: const Icon(FontAwesomeIcons.ellipsisVertical),
                onPressed: () {
                  // Handle notification options
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
