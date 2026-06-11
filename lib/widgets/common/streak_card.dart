import 'package:flutter/material.dart';

class StreakCard extends StatelessWidget {

  final int streak;

  const StreakCard({

    super.key,

    required this.streak,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.orange,

        borderRadius: BorderRadius.circular(20),

      ),

      child: Column(

        children: [

          const Icon(

            Icons.local_fire_department,

            color: Colors.white,

            size: 40,

          ),

          const SizedBox(height: 12),

          Text(

            "$streak Days",

            style: const TextStyle(

              color: Colors.white,

              fontSize: 28,

              fontWeight: FontWeight.bold,

            ),

          ),

          const Text(

            "Learning Streak",

            style: TextStyle(

              color: Colors.white,

            ),

          ),

        ],

      ),

    );

  }

}