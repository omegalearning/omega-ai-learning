import 'package:flutter/material.dart';

import '../../../data/fruits_data.dart';
import '../widgets/learning_grid_screen.dart';

class FruitsScreen extends StatelessWidget {
  const FruitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Fruit World",
      items: fruitData,
    );
  }
}