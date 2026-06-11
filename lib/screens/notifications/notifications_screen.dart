import 'package:flutter/material.dart';

import '../../widgets/app_bar_widget.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      "🎉 New AI Course Added",
      "🏆 Certificate Generated",
      "🔥 Flutter Course Updated",
      "📚 Continue Your Learning",
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Notifications",
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xffEEE8FF),
                child: Icon(
                  Icons.notifications,
                  color: Colors.deepPurple,
                ),
              ),
              title: Text(
                notifications[index],
              ),
            ),
          );
        },
      ),
    );
  }
}