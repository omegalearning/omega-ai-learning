import 'package:flutter/material.dart';

class AbcdScreen extends StatelessWidget {
  const AbcdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final letters = List.generate(
      26,
      (index) => String.fromCharCode(65 + index),
    );

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Learn ABCD"),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: letters.length,

        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),

        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.primaries[
                  index % Colors.primaries.length],
              borderRadius: BorderRadius.circular(22),
            ),

            child: Center(
              child: Text(
                letters[index],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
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