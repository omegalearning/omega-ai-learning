import 'package:flutter/material.dart';

import '../../../data/memory_game_data.dart';
import '../widgets/learning_grid_screen.dart';

class MemoryGameScreen extends StatelessWidget {
  const MemoryGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Memory Games",
      items: memoryGameData,
    );
  }
}