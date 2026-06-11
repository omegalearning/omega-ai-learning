import 'package:flutter/material.dart';

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  static const List<Map<String, dynamic>> colorsData = [
    {
      "name": "Red",
      "color": Colors.red,
      "emoji": "🍎",
      "object": "Apple",
    },
    {
      "name": "Blue",
      "color": Colors.blue,
      "emoji": "🦋",
      "object": "Butterfly",
    },
    {
      "name": "Green",
      "color": Colors.green,
      "emoji": "🌳",
      "object": "Tree",
    },
    {
      "name": "Yellow",
      "color": Colors.amber,
      "emoji": "🌞",
      "object": "Sun",
    },
    {
      "name": "Orange",
      "color": Colors.orange,
      "emoji": "🍊",
      "object": "Orange",
    },
    {
      "name": "Purple",
      "color": Colors.deepPurple,
      "emoji": "🍇",
      "object": "Grapes",
    },
    {
      "name": "Pink",
      "color": Colors.pink,
      "emoji": "🌸",
      "object": "Flower",
    },
    {
      "name": "Brown",
      "color": Colors.brown,
      "emoji": "🧸",
      "object": "Teddy",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Color World"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: colorsData.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: .95,
          ),

          itemBuilder: (context, index) {
            final item = colorsData[index];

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
                            item["emoji"],
                            style: const TextStyle(fontSize: 70),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            item["name"],
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Example: ${item["object"]}",
                            style: const TextStyle(fontSize: 20),
                          ),

                          const SizedBox(height: 24),

                          ElevatedButton.icon(
                            onPressed: () =>
                                Navigator.pop(context),
                            icon: const Icon(Icons.palette),
                            label: const Text("I Learned This Color"),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },

              child: Container(
                decoration: BoxDecoration(
                  color: item["color"],
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      item["emoji"],
                      style: const TextStyle(fontSize: 46),
                    ),

                    const SizedBox(height: 14),

                    Text(
                      item["name"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      item["object"],
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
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