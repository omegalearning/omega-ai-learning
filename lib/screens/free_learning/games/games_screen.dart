import 'package:flutter/material.dart';

import '../../../widgets/learning/game_card.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Brain Games",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: .82,
        children: [

          GameCard(
            title: "Memory",
            subtitle: "Match & Remember",
            icon: Icons.memory,
            color: Colors.deepPurple,
            onTap: () {},
          ),

          GameCard(
            title: "Quiz",
            subtitle: "Daily Questions",
            icon: Icons.quiz,
            color: Colors.orange,
            onTap: () {},
          ),

          GameCard(
            title: "Typing",
            subtitle: "Increase Speed",
            icon: Icons.keyboard,
            color: Colors.green,
            onTap: () {},
          ),

          GameCard(
            title: "Puzzle",
            subtitle: "Logic Builder",
            icon: Icons.extension,
            color: Colors.red,
            onTap: () {},
          ),

          GameCard(
            title: "IQ Test",
            subtitle: "Brain Challenge",
            icon: Icons.psychology,
            color: Colors.blue,
            onTap: () {},
          ),

          GameCard(
            title: "Coming Soon",
            subtitle: "More Learning Games",
            icon: Icons.rocket_launch,
            color: Colors.teal,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}