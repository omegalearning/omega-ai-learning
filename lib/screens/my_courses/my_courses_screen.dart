import 'package:flutter/material.dart';

import '../../repository/course_repository.dart';
import '../../widgets/app_bar_widget.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses =
        CourseRepository.getEnrolledCourses();

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "My Courses",
      ),

      body: courses.isEmpty
          ? const Center(
              child: Text(
                "No Enrolled Courses Yet",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];

                return Card(
                  elevation: 0,
                  margin:
                      const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor:
                          Color(0xffEEE8FF),
                      child: Icon(
                        Icons.play_lesson,
                        color: Colors.deepPurple,
                      ),
                    ),
                    title: Text(course.title),
                    subtitle: Text(course.category),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                    ),
                  ),
                );
              },
            ),
    );
  }
}