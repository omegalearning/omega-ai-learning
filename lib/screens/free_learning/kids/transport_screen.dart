import 'package:flutter/material.dart';

import '../../../data/transport_data.dart';
import '../widgets/learning_grid_screen.dart';

class TransportScreen extends StatelessWidget {
  const TransportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearningGridScreen(
      title: "Transport World",
      items: transportData,
    );
  }
}