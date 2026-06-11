import 'package:flutter/material.dart';

import '../../../data/kids_quiz_data.dart';
import '../widgets/learning_grid_screen.dart';

class KidsQuizScreen extends StatelessWidget {
  const KidsQuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Kids Quiz",
      items: kidsQuizData,
    );
  }
}