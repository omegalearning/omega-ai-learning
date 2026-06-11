import '../models/course_model.dart';
import 'course_repository.dart';

class CategoryRepository {
  CategoryRepository._();

  static List<String> getCategories() {
    final Set<String> categories = {};

    for (final CourseModel course
        in CourseRepository.getCourses()) {
      categories.add(course.category);
    }

    return categories.toList();
  }

  static List<CourseModel> getCoursesByCategory(
    String category,
  ) {
    return CourseRepository.getCourses()
        .where(
          (course) =>
              course.category.toLowerCase() ==
              category.toLowerCase(),
        )
        .toList();
  }
}