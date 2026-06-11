import 'package:flutter/material.dart';

class DailyStreakScreen extends StatelessWidget {

  const DailyStreakScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Daily Streak"),

        backgroundColor: Colors.white,

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const Icon(

              Icons.local_fire_department,

              color: Colors.orange,

              size: 90,

            ),

            const SizedBox(height:20),

            const Text(

              "7 Days",

              style: TextStyle(

                fontSize:40,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height:12),

            const Text(

              "Keep learning daily and earn bonus XP.",

              textAlign: TextAlign.center,

            ),

            const SizedBox(height:30),

            LinearProgressIndicator(

              value: .7,

              minHeight: 12,

              borderRadius: BorderRadius.circular(20),

            ),

          ],

        ),

      ),

    );

  }

}