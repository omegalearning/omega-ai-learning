import 'package:flutter/material.dart';

class RewardsScreen extends StatelessWidget {

  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Rewards"),

        backgroundColor: Colors.white,

      ),

      body: GridView.count(

        padding: const EdgeInsets.all(20),

        crossAxisCount: 2,

        crossAxisSpacing: 16,

        mainAxisSpacing: 16,

        children: const [

          _RewardCard("⭐","XP"),

          _RewardCard("🪙","Coins"),

          _RewardCard("🔥","Streak"),

          _RewardCard("🏆","Badges"),

        ],

      ),

    );

  }

}

class _RewardCard extends StatelessWidget {

  final String emoji;

  final String title;

  const _RewardCard(

      this.emoji,

      this.title,

      );

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

      ),

      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Text(

            emoji,

            style: const TextStyle(fontSize:50),

          ),

          const SizedBox(height:12),

          Text(

            title,

            style: const TextStyle(

              fontSize:20,

              fontWeight: FontWeight.bold,

            ),

          ),

        ],

      ),

    );

  }

}