import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> leaders = [

      {
        "rank": 1,
        "name": "Aarav Sharma",
        "points": "12,540 XP",
        "color": Colors.amber,
      },

      {
        "rank": 2,
        "name": "Priya Verma",
        "points": "11,920 XP",
        "color": Colors.grey,
      },

      {
        "rank": 3,
        "name": "Rahul Singh",
        "points": "11,210 XP",
        "color": Colors.orange,
      },

      {
        "rank": 4,
        "name": "You",
        "points": "8,450 XP",
        "color": Colors.deepPurple,
      },

      {
        "rank": 5,
        "name": "Anjali Gupta",
        "points": "7,920 XP",
        "color": Colors.blue,
      },

    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Leaderboard",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [

                  Color(0xff4F46E5),

                  Color(0xff7C3AED),

                ],
              ),
            ),

            child: const Column(

              children: [

                Icon(
                  Icons.emoji_events,
                  color: Colors.white,
                  size: 60,
                ),

                SizedBox(height: 12),

                Text(
                  "Top Learners",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Complete courses and earn XP to climb the leaderboard.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],

            ),

          ),

          const SizedBox(height: 28),

          ...leaders.map(

            (leader) => Container(

              margin: const EdgeInsets.only(bottom: 16),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

              ),

              child: ListTile(

                leading: CircleAvatar(

                  radius: 24,

                  backgroundColor:
                      (leader["color"] as Color).withValues(alpha:.15),

                  child: Text(

                    leader["rank"].toString(),

                    style: TextStyle(

                      color: leader["color"] as Color,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),

                title: Text(

                  leader["name"],

                  style: const TextStyle(

                    fontWeight: FontWeight.bold,

                  ),

                ),

                subtitle: Text(

                  leader["points"],

                ),

                trailing: const Icon(

                  Icons.arrow_forward_ios,

                  size: 16,

                ),

              ),

            ),

          ),

        ],

      ),

    );
  }
}