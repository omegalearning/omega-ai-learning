import 'package:flutter/material.dart';

import 'abcd_screen.dart';
import 'animals_screen.dart';
import 'birds_screen.dart';
import 'body_parts_screen.dart';
import 'colors_screen.dart';
import 'drawing_screen.dart';
import 'fruits_screen.dart';
import 'kids_quiz_screen.dart';
import 'memory_game_screen.dart';
import 'numbers_screen.dart';
import 'quiz_game_screen.dart';
import 'shapes_screen.dart';
import 'transport_screen.dart';
import 'vegetables_screen.dart';

class KidsScreen extends StatelessWidget {
  const KidsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [

      ("ABCD","🔤",const AbcdScreen()),

      ("Numbers","🔢",const NumbersScreen()),

      ("Colors","🎨",const ColorsScreen()),

      ("Shapes","⭐",const ShapesScreen()),

      ("Animals","🦁",const AnimalsScreen()),

      ("Birds","🦜",const BirdsScreen()),

      ("Fruits","🍎",const FruitsScreen()),

      ("Vegetables","🥕",const VegetablesScreen()),

      ("Body","👦",const BodyPartsScreen()),

      ("Transport","🚗",const TransportScreen()),

      ("Drawing","✏️",const DrawingScreen()),

      ("Memory","🧠",const MemoryGameScreen()),

      ("Quiz","❓",const KidsQuizScreen()),

      ("Quick Game","🎮",const QuizGameScreen()),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("OMKI Kids"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(

          itemCount: items.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 2,

            crossAxisSpacing: 14,

            mainAxisSpacing: 14,

            childAspectRatio: 1,
          ),

          itemBuilder: (_, index) {

            final item = items[index];

            return InkWell(

              borderRadius: BorderRadius.circular(22),

              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => item.$3,
                  ),
                );
              },

              child: Container(

                decoration: BoxDecoration(

                  color: Colors.primaries[
                          index %
                              Colors.primaries.length]
                      .shade400,

                  borderRadius:
                      BorderRadius.circular(22),
                ),

                child: Column(

                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    Text(
                      item.$2,
                      style:
                          const TextStyle(fontSize: 48),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      item.$1,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}