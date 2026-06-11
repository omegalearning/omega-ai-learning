import 'package:flutter/material.dart';

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({super.key});

  static const List<Map<String, String>> _numbers = [
    {"number": "1", "word": "One", "emoji": "🍎"},
    {"number": "2", "word": "Two", "emoji": "⭐"},
    {"number": "3", "word": "Three", "emoji": "⚽"},
    {"number": "4", "word": "Four", "emoji": "🐦"},
    {"number": "5", "word": "Five", "emoji": "🌸"},
    {"number": "6", "word": "Six", "emoji": "🚗"},
    {"number": "7", "word": "Seven", "emoji": "🌈"},
    {"number": "8", "word": "Eight", "emoji": "🎈"},
    {"number": "9", "word": "Nine", "emoji": "🍋"},
    {"number": "10", "word": "Ten", "emoji": "🦋"},
    {"number": "11", "word": "Eleven", "emoji": "🍪"},
    {"number": "12", "word": "Twelve", "emoji": "🎁"},
    {"number": "13", "word": "Thirteen", "emoji": "🐠"},
    {"number": "14", "word": "Fourteen", "emoji": "🌻"},
    {"number": "15", "word": "Fifteen", "emoji": "🍉"},
    {"number": "16", "word": "Sixteen", "emoji": "🚀"},
    {"number": "17", "word": "Seventeen", "emoji": "🐼"},
    {"number": "18", "word": "Eighteen", "emoji": "🎵"},
    {"number": "19", "word": "Nineteen", "emoji": "🦄"},
    {"number": "20", "word": "Twenty", "emoji": "☀️"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Number World"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: _numbers.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: .95,
          ),

          itemBuilder: (context, index) {
            final item = _numbers[index];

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
                            item["emoji"]!,
                            style: const TextStyle(fontSize: 60),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            item["number"]!,
                            style: const TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            item["word"]!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "Count, Learn & Remember!",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 20),

                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.check_circle),
                            label: const Text("Awesome!"),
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
                      item["emoji"]!,
                      style: const TextStyle(fontSize: 34),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      item["number"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      item["word"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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