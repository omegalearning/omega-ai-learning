import 'package:flutter/material.dart';

import '../../models/course_model.dart';
import '../ai/ai_mentor_screen.dart';
import '../search/search_screen.dart';
import 'widgets/category_section.dart';
import 'widgets/course_card.dart';
import 'widgets/hero_banner.dart';
import 'widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CourseModel> courses = [
      const CourseModel(
        id: "1",
        title: "Flutter App Development",
        description: "Learn Flutter from beginner to advanced level.",
        category: "Development",
        instructor: "OMKI Academy",
        image: "https://picsum.photos/400/300?1",
        price: 999,
        rating: 4.9,
        students: 1200,
        isBestSeller: true,
      ),
      const CourseModel(
        id: "2",
        title: "AI & ChatGPT Masterclass",
        description: "Master AI tools, ChatGPT and automation.",
        category: "Artificial Intelligence",
        instructor: "OMKI Academy",
        image: "https://picsum.photos/400/300?2",
        price: 1499,
        rating: 4.8,
        students: 980,
        isBestSeller: true,
      ),
      const CourseModel(
        id: "3",
        title: "Digital Marketing Pro",
        description: "Learn SEO, Ads and Social Media Marketing.",
        category: "Marketing",
        instructor: "OMKI Academy",
        image: "https://picsum.photos/400/300?3",
        price: 799,
        rating: 4.7,
        students: 850,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: const Text(
          "OMKI",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xffEEF2FF),
              child: Icon(
                Icons.notifications_none,
                color: Colors.deepPurple,
              ),
            ),
          ),
        ],
      ),

    

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              "👋 Welcome Back",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Start Learning Today",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            const HeroBanner(),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Categories",
            ),

            const SizedBox(height: 15),

            const CategorySection(),

            const SizedBox(height: 24),

            InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SearchScreen(),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search Courses...",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Featured Courses",
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 310,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: courses.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: 15),
                itemBuilder: (context, index) {
                  return CourseCard(
                    course: courses[index],
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Continue Learning",
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade400,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.play_circle_fill,
                    color: Colors.white,
                    size: 50,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Flutter Development",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "65% Completed",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "AI Mentor",
            ),

            const SizedBox(height: 15),

            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const AiMentorScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff4F46E5),
                      Color(0xff7C3AED),
                    ],
                  ),
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.smart_toy,
                        color: Colors.deepPurple,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Ask AI Mentor",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Get instant answers for your learning journey.",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}