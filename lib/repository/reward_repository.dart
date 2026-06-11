class RewardRepository {
  RewardRepository._();

  static final List<Map<String, dynamic>> _rewards = [];

  static List<Map<String, dynamic>> getRewards() {
    return List.unmodifiable(_rewards);
  }

  static void addReward({
    required String title,
    required int points,
  }) {
    _rewards.add({
      "title": title,
      "points": points,
    });
  }

  static int totalPoints() {
    int total = 0;

    for (final reward in _rewards) {
      total += reward["points"] as int;
    }

    return total;
  }

  static void clear() {
    _rewards.clear();
  }
}