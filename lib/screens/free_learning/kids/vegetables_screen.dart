import 'package:flutter/material.dart';

import '../../../data/vegetables_data.dart';
import '../widgets/learning_grid_screen.dart';

class VegetablesScreen extends StatelessWidget {
  const VegetablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Vegetable World",
      items: vegetableData,
    );
  }
}