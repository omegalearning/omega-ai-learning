import 'package:flutter/material.dart';

import '../ai/ai_mentor_screen.dart';
import '../courses/courses_screen.dart';
import '../free_learning/free_learning_screen.dart';
import '../profile/profile_screen.dart';
import 'home_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int selectedIndex = 0;

  final List<Widget> pages = const [

    HomeScreen(),

    CoursesScreen(),

    FreeLearningScreen(),

    AiMentorScreen(),

    ProfileScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: IndexedStack(

        index: selectedIndex,

        children: pages,

      ),

      bottomNavigationBar: NavigationBar(

        height: 72,

        backgroundColor: Colors.white,

        indicatorColor:
            Colors.deepPurple.withValues(alpha:.12),

        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {

          setState(() {

            selectedIndex = index;

          });

        },

        destinations: const [

          NavigationDestination(

            icon: Icon(Icons.home_outlined),

            selectedIcon: Icon(Icons.home),

            label: "Home",

          ),

          NavigationDestination(

            icon: Icon(Icons.menu_book_outlined),

            selectedIcon: Icon(Icons.menu_book),

            label: "Courses",

          ),

          NavigationDestination(

            icon: Icon(Icons.school_outlined),

            selectedIcon: Icon(Icons.school),

            label: "Learn",

          ),

          NavigationDestination(

            icon: Icon(Icons.smart_toy_outlined),

            selectedIcon: Icon(Icons.smart_toy),

            label: "AI",

          ),

          NavigationDestination(

            icon: Icon(Icons.person_outline),

            selectedIcon: Icon(Icons.person),

            label: "Profile",

          ),

        ],

      ),

    );

  }
}