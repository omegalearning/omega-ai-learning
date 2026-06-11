import 'package:flutter/material.dart';

class FlashcardsScreen extends StatelessWidget {
  const FlashcardsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("AI Flashcards"),

        backgroundColor: Colors.white,

      ),

      body: Center(

        child: Container(

          margin: const EdgeInsets.all(20),

          padding: const EdgeInsets.all(30),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius: BorderRadius.circular(24),

          ),

          child: const Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              Text(

                "Question",

                style: TextStyle(

                  fontSize: 18,

                ),

              ),

              SizedBox(height: 20),

              Text(

                "What is Flutter?",

                style: TextStyle(

                  fontSize: 30,

                  fontWeight: FontWeight.bold,

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}