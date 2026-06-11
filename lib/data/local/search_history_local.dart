import 'package:shared_preferences/shared_preferences.dart';

import 'local_keys.dart';

class SearchHistoryLocal {
  Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(
          LocalKeys.searchHistory,
        ) ??
        [];
  }

  Future<void> addSearch(String keyword) async {
    final prefs = await SharedPreferences.getInstance();

    final history = prefs.getStringList(
          LocalKeys.searchHistory,
        ) ??
        [];

    history.remove(keyword);

    history.insert(0, keyword);

    if (history.length > 15) {
      history.removeLast();
    }

    await prefs.setStringList(
      LocalKeys.searchHistory,
      history,
    );
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(
      LocalKeys.searchHistory,
    );
  }
}