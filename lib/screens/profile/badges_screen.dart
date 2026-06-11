import 'package:flutter/material.dart';

class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final badges = [
      ("🥉", "Beginner"),
      ("🥈", "Fast Learner"),
      ("🥇", "Top Performer"),
      ("🏆", "Champion"),
      ("💎", "Elite"),
      ("👑", "Legend"),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("My Badges"),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: badges.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final item = badges[index];

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  item.$1,
                  style: const TextStyle(fontSize: 60),
                ),

                const SizedBox(height: 15),

                Text(
                  item.$2,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}