import 'package:flutter/material.dart';

import '../models/course_model.dart';
import '../repository/course_repository.dart';

class CourseProvider extends ChangeNotifier {
  CourseProvider() {
    loadCourses();
  }

  List<CourseModel> _courses = [];
  List<CourseModel> _filteredCourses = [];

  bool _loading = false;

  String _selectedCategory = "All";
  String _searchQuery = "";

  List<CourseModel> get courses => _filteredCourses;

  bool get loading => _loading;

  String get selectedCategory => _selectedCategory;

  String get searchQuery => _searchQuery;

  Future<void> loadCourses() async {
    _loading = true;
    notifyListeners();

    _courses = CourseRepository.getCourses();
    _filteredCourses = List.from(_courses);

    _loading = false;
    notifyListeners();
  }

  void search(String value) {
    _searchQuery = value;

    if (value.trim().isEmpty) {
      _applyCategoryFilter();
      return;
    }

    final keyword = value.toLowerCase();

    _filteredCourses = _courses.where((course) {
      return course.title.toLowerCase().contains(keyword) ||
          course.description.toLowerCase().contains(keyword) ||
          course.category.toLowerCase().contains(keyword) ||
          course.instructor.toLowerCase().contains(keyword);
    }).toList();

    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    _applyCategoryFilter();
  }

  void _applyCategoryFilter() {
    if (_selectedCategory == "All") {
      _filteredCourses = List.from(_courses);
    } else {
      _filteredCourses = _courses.where((course) {
        return course.category.toLowerCase() ==
            _selectedCategory.toLowerCase();
      }).toList();
    }

    if (_searchQuery.isNotEmpty) {
      search(_searchQuery);
      return;
    }

    notifyListeners();
  }

  List<CourseModel> featuredCourses() {
    return _courses
        .where((course) => course.isBestSeller)
        .toList();
  }

  CourseModel? courseById(String id) {
    try {
      return _courses.firstWhere(
        (course) => course.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  void refreshCourses() {
    loadCourses();
  }
}