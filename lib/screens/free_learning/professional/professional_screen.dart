import 'package:flutter/material.dart';

import '../../../widgets/learning/challenge_card.dart';
import '../../../widgets/learning/learning_card.dart';
import '../../../widgets/learning/section_header.dart';

class ProfessionalScreen extends StatelessWidget {
  const ProfessionalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Professional Learning",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const ChallengeCard(
            title: "Career Growth Challenge",
            subtitle: "Learn one new skill every day",
          ),

          const SizedBox(height: 30),

          const SectionHeader(
            title: "Career Skills",
          ),

          const SizedBox(height: 18),

          LearningCard(
            title: "Leadership",
            subtitle: "Lead teams with confidence",
            icon: Icons.groups,
            color: Colors.blue,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Business Strategy",
            subtitle: "Scale your business smarter",
            icon: Icons.business_center,
            color: Colors.deepPurple,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Sales & Marketing",
            subtitle: "Increase revenue effectively",
            icon: Icons.trending_up,
            color: Colors.green,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "AI Productivity",
            subtitle: "Automate daily work using AI",
            icon: Icons.smart_toy,
            color: Colors.orange,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Public Speaking",
            subtitle: "Improve communication skills",
            icon: Icons.mic,
            color: Colors.red,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Financial Planning",
            subtitle: "Build long-term wealth",
            icon: Icons.account_balance_wallet,
            color: Colors.teal,
            onTap: () {},
          ),

          const SizedBox(height: 30),

        ],
      ),
    );
  }
}