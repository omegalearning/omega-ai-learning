import 'package:flutter/material.dart';

class LearningItemModel {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;

  const LearningItemModel({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
  });
}