import 'package:flutter/material.dart';

import '../../../widgets/learning/challenge_card.dart';
import '../../../widgets/learning/learning_card.dart';
import '../../../widgets/learning/section_header.dart';

class SchoolScreen extends StatelessWidget {
  const SchoolScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "School Learning",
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
            title: "Today's Learning Challenge",
            subtitle: "Complete 3 lessons and earn 150 XP",
          ),

          const SizedBox(height: 28),

          const SectionHeader(
            title: "Core Subjects",
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Mathematics",
            subtitle:
                "Numbers • Algebra • Geometry • Fractions • Measurement",
            icon: Icons.calculate_rounded,
            color: Colors.blue,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Science",
            subtitle:
                "Physics • Chemistry • Biology • Environment • Space",
            icon: Icons.science_rounded,
            color: Colors.green,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "English",
            subtitle:
                "Grammar • Vocabulary • Reading • Writing • Speaking",
            icon: Icons.menu_book_rounded,
            color: Colors.deepPurple,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Hindi",
            subtitle:
                "स्वर • व्यंजन • व्याकरण • पठन • लेखन",
            icon: Icons.translate_rounded,
            color: Colors.redAccent,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Social Science",
            subtitle:
                "History • Geography • Civics • Economics",
            icon: Icons.public,
            color: Colors.orange,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "Computer Science",
            subtitle:
                "Computer Basics • Internet • Coding • AI Fundamentals",
            icon: Icons.computer_rounded,
            color: Colors.teal,
            onTap: () {},
          ),

          const SizedBox(height: 16),

          LearningCard(
            title: "General Knowledge",
            subtitle:
                "Current Affairs • World • India • Sports • Science Facts",
            icon: Icons.lightbulb_outline_rounded,
            color: Colors.amber,
            onTap: () {},
          ),

          const SizedBox(height: 32),

          const SectionHeader(
            title: "Learning Benefits",
          ),

          const SizedBox(height: 16),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "✔ AI Tutor Support",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "✔ Voice Learning",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "✔ Practice Quiz",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "✔ XP & Rewards",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "✔ Certificate on Completion",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}