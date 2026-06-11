import 'package:flutter/material.dart';

class EnrollmentProvider extends ChangeNotifier {
  final List<String> _enrolledCourseIds = [];

  List<String> get enrolledCourseIds =>
      _enrolledCourseIds;

  bool isEnrolled(String courseId) {
    return _enrolledCourseIds.contains(courseId);
  }

  void enroll(String courseId) {
    if (!_enrolledCourseIds.contains(courseId)) {
      _enrolledCourseIds.add(courseId);
      notifyListeners();
    }
  }
}