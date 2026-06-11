import 'package:flutter/material.dart';

class ShapesScreen extends StatelessWidget {
  const ShapesScreen({super.key});

  static const List<Map<String, dynamic>> shapes = [
    {
      "name": "Circle",
      "emoji": "⚪",
      "description": "Round like a ball",
    },
    {
      "name": "Square",
      "emoji": "⬜",
      "description": "Four equal sides",
    },
    {
      "name": "Triangle",
      "emoji": "🔺",
      "description": "Three sides",
    },
    {
      "name": "Rectangle",
      "emoji": "▭",
      "description": "Long square shape",
    },
    {
      "name": "Star",
      "emoji": "⭐",
      "description": "Shining in the sky",
    },
    {
      "name": "Heart",
      "emoji": "❤️",
      "description": "Shape of love",
    },
    {
      "name": "Diamond",
      "emoji": "🔷",
      "description": "Sparkling diamond",
    },
    {
      "name": "Oval",
      "emoji": "🥚",
      "description": "Egg shape",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Shape World"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: shapes.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: .95,
          ),

          itemBuilder: (context, index) {
            final shape = shapes[index];

            return InkWell(
              borderRadius: BorderRadius.circular(24),

              onTap: () {
                showModalBottomSheet(
                  context: context,
                  showDragHandle: true,
                  builder: (_) {
                    return Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,

                        children: [

                          Text(
                            shape["emoji"],
                            style: const TextStyle(fontSize: 70),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            shape["name"],
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            shape["description"],
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18),
                          ),

                          const SizedBox(height: 24),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Awesome!"),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },

              child: Container(
                decoration: BoxDecoration(
                  color: Colors
                      .primaries[index % Colors.primaries.length]
                      .shade400,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    Text(
                      shape["emoji"],
                      style: const TextStyle(fontSize: 54),
                    ),

                    const SizedBox(height: 14),

                    Text(
                      shape["name"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),

                      child: Text(
                        shape["description"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}