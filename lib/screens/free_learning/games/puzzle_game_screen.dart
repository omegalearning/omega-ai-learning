import 'package:flutter/material.dart';

class PuzzleGameScreen extends StatelessWidget {
  const PuzzleGameScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Puzzle Game"),

        backgroundColor: Colors.white,

        surfaceTintColor: Colors.transparent,

      ),

      body: GridView.builder(

        padding: const EdgeInsets.all(20),

        itemCount: 9,

        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(

          crossAxisCount: 3,

          crossAxisSpacing: 12,

          mainAxisSpacing: 12,

        ),

        itemBuilder: (context, index) {

          return Container(

            decoration: BoxDecoration(

              color: Colors.blue.shade100,

              borderRadius: BorderRadius.circular(18),

            ),

            child: Center(

              child: Text(

                "${index + 1}",

                style: const TextStyle(

                  fontSize: 30,

                  fontWeight: FontWeight.bold,

                ),

              ),

            ),

          );

        },

      ),

    );

  }

}