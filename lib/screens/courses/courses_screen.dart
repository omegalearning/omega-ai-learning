import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/course_model.dart';
import '../../providers/course_provider.dart';
import '../../widgets/app_bar_widget.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().loadCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CourseProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: const Color(0xffF8FAFC),

          appBar: const AppBarWidget(
            title: "All Courses",
            showBackButton: false,
          ),

          body: Column(
            children: [

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  12,
                ),
                child: TextField(
                  onChanged: provider.search,
                  decoration: InputDecoration(
                    hintText: "Search courses...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: provider.loading
                    ? const Center(
                        child:
                            CircularProgressIndicator(),
                      )
                    : provider.courses.isEmpty
                        ? const Center(
                            child: Text(
                              "No courses found",
                            ),
                          )
                        : ListView.builder(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 20,
                            ),
                            itemCount:
                                provider.courses.length,
                            itemBuilder:
                                (context, index) {
                              final CourseModel course =
                                  provider.courses[index];

                              return Container(
                                margin:
                                    const EdgeInsets.only(
                                  bottom: 18,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius
                                          .circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey
                                          .withValues(
                                        alpha: 0.10,
                                      ),
                                      blurRadius: 8,
                                      offset:
                                          const Offset(
                                        0,
                                        4,
                                      ),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  contentPadding:
                                      const EdgeInsets
                                          .all(14),

                                  leading: CircleAvatar(
                                    radius: 30,
                                    backgroundColor:
                                        Colors
                                            .deepPurple
                                            .shade50,
                                    child: const Icon(
                                      Icons.menu_book,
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
                                      fontSize: 16,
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
                                            size: 16,
                                            color: Colors
                                                .amber,
                                          ),

                                          const SizedBox(
                                              width: 4),

                                          Text(
                                            course.rating
                                                .toString(),
                                          ),

                                          const Spacer(),

                                          Text(
                                            "₹${course.price.toStringAsFixed(0)}",
                                            style:
                                                const TextStyle(
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                              color: Colors
                                                  .deepPurple,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  trailing: const Icon(
                                    Icons
                                        .arrow_forward_ios,
                                    size: 18,
                                  ),

                                  onTap: () {
                                    // Course Details
                                  },
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}