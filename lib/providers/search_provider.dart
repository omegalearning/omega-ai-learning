import 'package:flutter/material.dart';

import '../models/course_model.dart';
import '../repository/course_repository.dart';

class SearchProvider extends ChangeNotifier {
  List<CourseModel> _results = [];

  String _keyword = "";

  List<CourseModel> get results => _results;

  String get keyword => _keyword;

  void search(String value) {
    _keyword = value;

    _results = CourseRepository.searchCourses(value);

    notifyListeners();
  }

  void clear() {
    _keyword = "";

    _results = [];

    notifyListeners();
  }
}