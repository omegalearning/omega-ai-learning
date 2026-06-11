import 'package:shared_preferences/shared_preferences.dart';

import 'local_keys.dart';

class RecentCourseLocal {
  Future<List<String>> getRecentCourses() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(
          LocalKeys.recentCourses,
        ) ??
        [];
  }

  Future<void> saveCourse(
    String courseId,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final courses = prefs.getStringList(
          LocalKeys.recentCourses,
        ) ??
        [];

    courses.remove(courseId);

    courses.insert(0, courseId);

    if (courses.length > 10) {
      courses.removeLast();
    }

    await prefs.setStringList(
      LocalKeys.recentCourses,
      courses,
    );
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(
      LocalKeys.recentCourses,
    );
  }
}