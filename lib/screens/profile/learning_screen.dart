import 'package:flutter/material.dart';

class LearningScreen extends StatelessWidget {
  const LearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        title: const Text("Learning Dashboard"),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        children: const [
          _StatCard(
            title: "Enrolled",
            value: "12",
            icon: Icons.menu_book,
          ),
          _StatCard(
            title: "Completed",
            value: "5",
            icon: Icons.check_circle,
          ),
          _StatCard(
            title: "Certificates",
            value: "3",
            icon: Icons.workspace_premium,
          ),
          _StatCard(
            title: "Skill Score",
            value: "850",
            icon: Icons.trending_up,
          ),
          _StatCard(
            title: "Learning Hours",
            value: "125",
            icon: Icons.timer,
          ),
          _StatCard(
            title: "Rank",
            value: "#245",
            icon: Icons.emoji_events,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.deepPurple,
            size: 35,
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title),
        ],
      ),
    );
  }
}