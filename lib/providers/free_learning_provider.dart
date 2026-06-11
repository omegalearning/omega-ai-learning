import 'package:flutter/material.dart';

import '../models/learning_section_model.dart';
import '../repository/free_learning_repository.dart';

class FreeLearningProvider extends ChangeNotifier {

  FreeLearningProvider(this._repository);

  final FreeLearningRepository _repository;

  List<LearningSectionModel> _sections = [];

  List<LearningSectionModel> get sections => _sections;

  void load() {
    _sections = _repository.getSections();
    notifyListeners();
  }

}