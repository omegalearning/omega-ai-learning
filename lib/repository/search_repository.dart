import '../models/course_model.dart';
import 'course_repository.dart';

class SearchRepository {
  SearchRepository._();

  static List<CourseModel> search(
    String keyword,
  ) {
    return CourseRepository.searchCourses(keyword);
  }

  static List<String> suggestions(
    String keyword,
  ) {
    final result = search(keyword);

    return result.map((e) => e.title).toList();
  }
}