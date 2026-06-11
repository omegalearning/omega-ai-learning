import 'package:flutter/material.dart';

import '../../../data/drawing_data.dart';
import '../widgets/learning_grid_screen.dart';

class DrawingScreen extends StatelessWidget {
  const DrawingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Drawing Time",
      items: drawingData,
    );
  }
}