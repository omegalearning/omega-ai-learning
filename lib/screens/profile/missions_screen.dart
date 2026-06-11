import 'package:flutter/material.dart';

class MissionsScreen extends StatelessWidget {
  const MissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final missions = [

      "Complete 1 Lesson",

      "Play 1 Brain Game",

      "Ask AI Mentor",

      "Invite 1 Friend",

      "Complete Quiz",

    ];

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Daily Missions"),

        backgroundColor: Colors.white,

      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(20),

        itemCount: missions.length,

        itemBuilder: (context,index){

          return CheckboxListTile(

            value: false,

            onChanged: (_){},

            title: Text(missions[index]),

            secondary: const Icon(

              Icons.flag,

              color: Colors.deepPurple,

            ),

          );

        },

      ),

    );

  }

}