import 'package:flutter/material.dart';

import '../../../data/body_parts_data.dart';
import '../widgets/learning_grid_screen.dart';

class BodyPartsScreen extends StatelessWidget {
  const BodyPartsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Body Parts",
      items: bodyPartsData,
    );
  }
}