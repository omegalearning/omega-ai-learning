import 'package:flutter/material.dart';

import '../../widgets/app_bar_widget.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Admin Dashboard",
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCard(
            title: "Total Courses",
            value: "25",
            icon: Icons.menu_book,
          ),
          _buildCard(
            title: "Total Students",
            value: "12,450",
            icon: Icons.people,
          ),
          _buildCard(
            title: "Certificates Issued",
            value: "4,820",
            icon: Icons.workspace_premium,
          ),
          _buildCard(
            title: "Revenue",
            value: "₹8,45,000",
            icon: Icons.currency_rupee,
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.deepPurple.shade100,
            child: Icon(
              icon,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}