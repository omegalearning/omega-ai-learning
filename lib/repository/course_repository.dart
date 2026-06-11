import '../data/courses_content.dart';
import '../models/course_model.dart';

class CourseRepository {
  CourseRepository._();

  static final List<CourseModel> _enrolledCourses = [];

  static List<CourseModel> getCourses() {
    return List.unmodifiable(coursesContent);
  }

  static List<CourseModel> getFeaturedCourses() {
    return coursesContent
        .where((course) => course.isBestSeller)
        .toList(growable: false);
  }

  static List<CourseModel> getCoursesByCategory(
    String category,
  ) {
    return coursesContent
        .where(
          (course) =>
              course.category.toLowerCase() ==
              category.toLowerCase(),
        )
        .toList(growable: false);
  }

  static List<CourseModel> searchCourses(
    String keyword,
  ) {
    if (keyword.trim().isEmpty) {
      return getCourses();
    }

    final query = keyword.toLowerCase();

    return coursesContent.where((course) {
      return course.title
              .toLowerCase()
              .contains(query) ||
          course.description
              .toLowerCase()
              .contains(query) ||
          course.category
              .toLowerCase()
              .contains(query) ||
          course.instructor
              .toLowerCase()
              .contains(query);
    }).toList(growable: false);
  }

  static List<CourseModel> getEnrolledCourses() {
    return List.unmodifiable(_enrolledCourses);
  }

  static bool isEnrolled(
    String courseId,
  ) {
    return _enrolledCourses.any(
      (course) => course.id == courseId,
    );
  }

  static void enrollCourse(
    CourseModel course,
  ) {
    if (!isEnrolled(course.id)) {
      _enrolledCourses.add(course);
    }
  }

  static void removeEnrollment(
    String courseId,
  ) {
    _enrolledCourses.removeWhere(
      (course) => course.id == courseId,
    );
  }

  static CourseModel? getCourseById(
    String id,
  ) {
    try {
      return coursesContent.firstWhere(
        (course) => course.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  static int totalCourses() {
    return coursesContent.length;
  }

  static int enrolledCount() {
    return _enrolledCourses.length;
  }

  static List<String> categories() {
    return coursesContent
        .map((e) => e.category)
        .toSet()
        .toList()
      ..sort();
  }

  static List<CourseModel> certificateCourses() {
    return coursesContent
        .where(
          (course) => course.certificateEnabled,
        )
        .toList(growable: false);
  }
}