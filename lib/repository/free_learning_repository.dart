import '../data/free_learning_content.dart';
import '../models/learning_section_model.dart';

class FreeLearningRepository {

  const FreeLearningRepository();

  List<LearningSectionModel> getSections() {
    return freeLearningSections;
  }

}