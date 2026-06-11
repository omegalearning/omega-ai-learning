import 'package:flutter/material.dart';

import '../../../data/quiz_game_data.dart';
import '../widgets/learning_grid_screen.dart';

class QuizGameScreen extends StatelessWidget {
  const QuizGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Quiz Games",
      items: quizGameData,
    );
  }
}