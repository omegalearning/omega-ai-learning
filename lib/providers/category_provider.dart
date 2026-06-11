import 'package:flutter/material.dart';

import '../repository/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  List<String> _categories = [];

  List<String> get categories => _categories;

  void loadCategories() {
    _categories = CategoryRepository.getCategories();

    notifyListeners();
  }

  void refresh() {
    loadCategories();
  }
}