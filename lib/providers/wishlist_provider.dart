import 'package:flutter/material.dart';

class WishlistProvider extends ChangeNotifier {
  final List<String> _wishlistCourseIds = [];

  List<String> get wishlistCourseIds =>
      _wishlistCourseIds;

  bool isInWishlist(String courseId) {
    return _wishlistCourseIds.contains(courseId);
  }

  void toggleWishlist(String courseId) {
    if (_wishlistCourseIds.contains(courseId)) {
      _wishlistCourseIds.remove(courseId);
    } else {
      _wishlistCourseIds.add(courseId);
    }

    notifyListeners();
  }
}