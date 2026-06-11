import 'package:flutter/material.dart';

import '../../../widgets/learning/challenge_card.dart';
import '../../../widgets/learning/learning_card.dart';
import '../../../widgets/learning/section_header.dart';

class SeniorScreen extends StatelessWidget {
  const SeniorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Senior Learning",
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
            title: "Stay Active & Learn",
            subtitle: "Keep your mind sharp every day",
          ),

          const SizedBox(height: 30),

          const SectionHeader(
            title: "Recommended",
          ),

          const SizedBox(height: 18),

          LearningCard(
            title: "Digital Literacy",
            subtitle: "Use smartphone & internet easily",
            icon: Icons.phone_android,
            color: Colors.blue,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Health & Wellness",
            subtitle: "Healthy habits for daily life",
            icon: Icons.favorite,
            color: Colors.red,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Yoga & Meditation",
            subtitle: "Relax your body & mind",
            icon: Icons.self_improvement,
            color: Colors.green,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Memory Exercises",
            subtitle: "Improve focus & memory",
            icon: Icons.psychology,
            color: Colors.deepPurple,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Financial Awareness",
            subtitle: "Safe banking & digital payments",
            icon: Icons.savings,
            color: Colors.orange,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Fun Brain Games",
            subtitle: "Enjoy learning through games",
            icon: Icons.extension,
            color: Colors.teal,
            onTap: () {},
          ),

          const SizedBox(height: 30),

        ],
      ),
    );
  }
}