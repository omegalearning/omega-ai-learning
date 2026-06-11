import 'package:flutter/material.dart';

import '../models/learning_item_model.dart';

const List<LearningItemModel> quizGameData = [

  LearningItemModel(
    title: "Quick Match",
    subtitle: "Choose the correct answer",
    emoji: "⚡",
    color: Colors.orange,
  ),

  LearningItemModel(
    title: "Picture Hunt",
    subtitle: "Find the right picture",
    emoji: "🖼️",
    color: Colors.blue,
  ),

  LearningItemModel(
    title: "Memory Challenge",
    subtitle: "Remember and answer",
    emoji: "🧠",
    color: Colors.green,
  ),

  LearningItemModel(
    title: "Emoji Puzzle",
    subtitle: "Guess using emojis",
    emoji: "😀",
    color: Colors.purple,
  ),

  LearningItemModel(
    title: "Speed Quiz",
    subtitle: "Answer before time ends",
    emoji: "⏱️",
    color: Colors.red,
  ),
];