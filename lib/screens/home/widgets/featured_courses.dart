import 'package:flutter/material.dart';

class FeaturedCourses extends StatelessWidget {
  const FeaturedCourses({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> courses = [
      {
        "title": "Flutter Masterclass",
        "lessons": "32 Lessons",
        "rating": "4.9",
        "color": const Color(0xff5B4CF0),
        "icon": Icons.flutter_dash,
      },
      {
        "title": "AI Prompt Engineering",
        "lessons": "24 Lessons",
        "rating": "4.8",
        "color": Colors.deepOrange,
        "icon": Icons.smart_toy,
      },
      {
        "title": "Data Science Bootcamp",
        "lessons": "40 Lessons",
        "rating": "4.9",
        "color": Colors.teal,
        "icon": Icons.analytics_outlined,
      },
    ];

    return Column(
      children: List.generate(
        courses.length,
        (index) {
          final course = courses[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha:0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor:
                      (course["color"] as Color).withValues(alpha:0.15),
                  child: Icon(
                    course["icon"] as IconData,
                    color: course["color"] as Color,
                    size: 32,
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course["title"] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        course["lessons"] as String,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            course["rating"] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: course["color"] as Color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text("Start"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}