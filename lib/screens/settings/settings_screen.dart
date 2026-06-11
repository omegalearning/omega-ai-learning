import 'package:flutter/material.dart';

import '../../widgets/app_bar_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget buildTile({
    required IconData icon,
    required String title,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xffEEE8FF),
          child: Icon(
            icon,
            color: Colors.deepPurple,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Settings",
        showBackButton: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildTile(
              icon: Icons.person,
              title: "Account",
            ),
            buildTile(
              icon: Icons.notifications,
              title: "Notifications",
            ),
            buildTile(
              icon: Icons.lock,
              title: "Privacy",
            ),
            buildTile(
              icon: Icons.language,
              title: "Language",
            ),
            buildTile(
              icon: Icons.help,
              title: "Help & Support",
            ),
            buildTile(
              icon: Icons.info,
              title: "About App",
            ),
          ],
        ),
      ),
    );
  }
}