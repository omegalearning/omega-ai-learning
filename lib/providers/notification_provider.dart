import 'package:flutter/material.dart';

class NotificationProvider extends ChangeNotifier {
  final List<String> _notifications = [];

  List<String> get notifications =>
      List.unmodifiable(_notifications);

  int get unreadCount =>
      _notifications.length;

  void addNotification(String message) {
    _notifications.insert(0, message);

    notifyListeners();
  }

  void removeNotification(int index) {
    if (index < 0 ||
        index >= _notifications.length) {
      return;
    }

    _notifications.removeAt(index);

    notifyListeners();
  }

  void clear() {
    _notifications.clear();

    notifyListeners();
  }
}