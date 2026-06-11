import 'package:flutter/material.dart';

import '../../models/course_model.dart';
import '../../repository/course_repository.dart';
import '../../widgets/app_bar_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  late List<CourseModel> allCourses;
  late List<CourseModel> filteredCourses;

  @override
  void initState() {
    super.initState();

    allCourses = CourseRepository.getCourses();
    filteredCourses = List.from(allCourses);
  }

  void searchCourses(String query) {
    final keyword = query.trim().toLowerCase();

    setState(() {
      if (keyword.isEmpty) {
        filteredCourses = List.from(allCourses);
        return;
      }

      filteredCourses = allCourses.where((course) {
        return course.title
                .toLowerCase()
                .contains(keyword) ||
            course.description
                .toLowerCase()
                .contains(keyword) ||
            course.category
                .toLowerCase()
                .contains(keyword) ||
            course.instructor
                .toLowerCase()
                .contains(keyword);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget buildChip(String text) {
    return ActionChip(
      label: Text(text),
      onPressed: () {
        _searchController.text = text;
        searchCourses(text);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Search",
        showBackButton: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: _searchController,
              onChanged: searchCourses,
              decoration: InputDecoration(
                hintText: "Search courses, AI, Flutter...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.mic_none),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [

                  buildChip("Flutter"),

                  const SizedBox(width: 10),

                  buildChip("AI"),

                  const SizedBox(width: 10),

                  buildChip("Python"),

                  const SizedBox(width: 10),

                  buildChip("Marketing"),

                ],
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: filteredCourses.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [

                          Icon(
                            Icons.search_off,
                            size: 60,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "No courses found",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount:
                          filteredCourses.length,
                      itemBuilder:
                          (context, index) {

                        final course =
                            filteredCourses[index];

                        return Card(
                          elevation: 0,
                          margin:
                              const EdgeInsets.only(
                            bottom: 16,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(18),
                          ),
                          child: ListTile(

                            contentPadding:
                                const EdgeInsets.all(12),

                            leading:
                                CircleAvatar(
                              radius: 28,
                              backgroundColor:
                                  Colors
                                      .deepPurple
                                      .shade50,
                              child: const Icon(
                                Icons.school,
                                color: Colors
                                    .deepPurple,
                              ),
                            ),

                            title: Text(
                              course.title,
                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            subtitle: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [

                                const SizedBox(
                                    height: 4),

                                Text(
                                  course.category,
                                ),

                                const SizedBox(
                                    height: 6),

                                Row(
                                  children: [

                                    const Icon(
                                      Icons.star,
                                      size: 15,
                                      color: Colors
                                          .orange,
                                    ),

                                    const SizedBox(
                                        width: 4),

                                    Text(
                                      course.rating
                                          .toString(),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            trailing: Text(
                              course.price == 0
                                  ? "FREE"
                                  : "₹${course.price.toStringAsFixed(0)}",
                              style:
                                  const TextStyle(
                                color:
                                    Colors.deepPurple,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}