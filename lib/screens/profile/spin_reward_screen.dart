import 'package:flutter/material.dart';

class SpinRewardScreen extends StatelessWidget {
  const SpinRewardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Spin & Win"),

        backgroundColor: Colors.white,

        surfaceTintColor: Colors.transparent,

      ),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Text(
              "🎡",
              style: TextStyle(fontSize: 120),
            ),

            const SizedBox(height: 20),

            const Text(
              "Daily Lucky Spin",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              "Win Coins • XP • Rewards",
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {},
              child: const Text("SPIN NOW"),
            ),

          ],

        ),

      ),

    );

  }

}