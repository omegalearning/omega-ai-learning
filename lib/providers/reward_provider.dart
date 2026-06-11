import 'package:flutter/material.dart';

class RewardProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _rewards = [];

  int _points = 0;

  int get totalPoints => _points;

  List<Map<String, dynamic>> get rewards =>
      List.unmodifiable(_rewards);

  void addReward({
    required String title,
    required int points,
  }) {
    _rewards.add({
      "title": title,
      "points": points,
    });

    _points += points;

    notifyListeners();
  }

  void clearRewards() {
    _rewards.clear();

    _points = 0;

    notifyListeners();
  }
}