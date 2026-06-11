import 'package:flutter/material.dart';

import '../../../data/birds_data.dart';
import '../widgets/learning_grid_screen.dart';

class BirdsScreen extends StatelessWidget {
  const BirdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Bird World",
      items: birdData,
    );
  }
}