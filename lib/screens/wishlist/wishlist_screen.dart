import 'package:flutter/material.dart';

import '../../widgets/app_bar_widget.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> wishlist = [
      {
        "title": "Flutter Development",
        "category": "Development",
        "price": 999,
      },
      {
        "title": "AI Masterclass",
        "category": "Artificial Intelligence",
        "price": 1499,
      },
      {
        "title": "Digital Marketing",
        "category": "Marketing",
        "price": 799,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: const AppBarWidget(
        title: "Wishlist",
        showBackButton: false,
      ),

      body: wishlist.isEmpty
          ? const Center(
              child: Text(
                "No courses added yet",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final course = wishlist[index];

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xffEEE8FF),
                      child: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                    ),
                    title: Text(
                      course["title"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      course["category"],
                    ),
                    trailing: Text(
                      "₹${course["price"]}",
                      style: const TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}