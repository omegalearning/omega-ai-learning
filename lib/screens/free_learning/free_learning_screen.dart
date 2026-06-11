import 'package:flutter/material.dart';

import '../../widgets/learning/age_card.dart';
import '../../widgets/learning/challenge_card.dart';
import '../../widgets/learning/section_header.dart';

import 'games/games_screen.dart';
import 'kids/kids_screen.dart';
import 'professional/professional_screen.dart';
import 'school/school_screen.dart';
import 'senior/senior_screen.dart';
import 'students/students_screen.dart';

class FreeLearningScreen extends StatelessWidget {
  const FreeLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Free Learning",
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
            title: "Daily Learning Challenge",
            subtitle:
                "Complete today's challenge and earn XP + Coins",
          ),

          const SizedBox(height: 30),

          const SectionHeader(
            title: "Choose Learning Path",
          ),

          const SizedBox(height: 18),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: .95,
            children: [

              AgeCard(
                title: "Kids",
                age: "2 - 8 Years",
                icon: Icons.child_care,
                color: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const KidsScreen(),
                    ),
                  );
                },
              ),

              AgeCard(
                title: "School",
                age: "Class 1 - 12",
                icon: Icons.school,
                color: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SchoolScreen(),
                    ),
                  );
                },
              ),

              AgeCard(
                title: "Students",
                age: "College",
                icon: Icons.menu_book,
                color: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StudentsScreen(),
                    ),
                  );
                },
              ),

              AgeCard(
                title: "Professional",
                age: "Career Growth",
                icon: Icons.work,
                color: Colors.deepPurple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const ProfessionalScreen(),
                    ),
                  );
                },
              ),

              AgeCard(
                title: "Senior",
                age: "50+ Learning",
                icon: Icons.favorite,
                color: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SeniorScreen(),
                    ),
                  );
                },
              ),

              AgeCard(
                title: "Brain Games",
                age: "Play & Learn",
                icon: Icons.extension,
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GamesScreen(),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}