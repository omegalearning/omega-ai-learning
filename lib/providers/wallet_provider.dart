import 'package:flutter/material.dart';

class WalletProvider extends ChangeNotifier {
  double _balance = 0;

  final List<double> _history = [];

  double get balance => _balance;

  List<double> get history =>
      List.unmodifiable(_history);

  void setBalance(double amount) {
    _balance = amount;

    notifyListeners();
  }

  void addMoney(double amount) {
    _balance += amount;

    _history.add(amount);

    notifyListeners();
  }

  bool withdraw(double amount) {
    if (_balance < amount) {
      return false;
    }

    _balance -= amount;

    _history.add(-amount);

    notifyListeners();

    return true;
  }

  void reset() {
    _balance = 0;

    _history.clear();

    notifyListeners();
  }
}