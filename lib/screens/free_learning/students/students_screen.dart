import 'package:flutter/material.dart';

import '../../../widgets/learning/challenge_card.dart';
import '../../../widgets/learning/learning_card.dart';
import '../../../widgets/learning/section_header.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "College Students",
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
            title: "Daily Skill Upgrade",
            subtitle: "Complete one lesson and earn XP",
          ),

          const SizedBox(height: 30),

          const SectionHeader(
            title: "Popular Skills",
          ),

          const SizedBox(height: 18),

          LearningCard(
            title: "Programming",
            subtitle: "Flutter, Python, Java & C++",
            icon: Icons.code,
            color: Colors.blue,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Artificial Intelligence",
            subtitle: "AI Tools & ChatGPT",
            icon: Icons.smart_toy,
            color: Colors.deepPurple,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Digital Marketing",
            subtitle: "SEO, Ads & Social Media",
            icon: Icons.campaign,
            color: Colors.orange,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Communication Skills",
            subtitle: "Interview & Personality",
            icon: Icons.record_voice_over,
            color: Colors.green,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Placement Preparation",
            subtitle: "Aptitude & Mock Interview",
            icon: Icons.work_outline,
            color: Colors.red,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Financial Literacy",
            subtitle: "Money, Budget & Investing",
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