import 'package:flutter/material.dart';

import '../models/kids_lesson_model.dart';
import '../repository/kids_repository.dart';

class KidsProvider extends ChangeNotifier {
  KidsProvider({
    KidsRepository? repository,
  }) : repository = repository ?? const KidsRepository();

  final KidsRepository repository;

  bool loading = false;

  List<KidsLessonModel> lessons = [];

  Future<void> loadLessons() async {
    loading = true;
    notifyListeners();

    lessons = await repository.getLessons();

    loading = false;
    notifyListeners();
  }
}