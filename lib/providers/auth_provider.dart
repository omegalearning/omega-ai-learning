import 'package:flutter/material.dart';

import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;

  UserModel? _currentUser;

  bool get isLoggedIn => _isLoggedIn;

  bool get isLoading => _isLoading;

  UserModel? get currentUser => _currentUser;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;

    notifyListeners();

    await Future.delayed(
      const Duration(seconds: 2),
    );

    _currentUser = UserModel(
      id: "1",
      name: "OMKI User",
      email: email,
      image: "",
      completedCourses: 2,
      certificates: 1,
      xp: 120,
      level: 2,
      wishlist: const [],
      enrolledCourses: const [],
    );

    _isLoggedIn = true;
    _isLoading = false;

    notifyListeners();
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;

    notifyListeners();

    await Future.delayed(
      const Duration(seconds: 2),
    );

    _currentUser = UserModel(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      name: name,
      email: email,
      image: "",
      completedCourses: 0,
      certificates: 0,
      xp: 0,
      level: 1,
      wishlist: const [],
      enrolledCourses: const [],
    );

    _isLoggedIn = true;
    _isLoading = false;

    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    _isLoggedIn = false;

    notifyListeners();
  }
}