import 'package:flutter/material.dart';

class AnimalsScreen extends StatelessWidget {
  const AnimalsScreen({super.key});

  static const List<Map<String, String>> animals = [
    {
      "name": "Lion",
      "emoji": "🦁",
      "info": "The lion is called the king of the jungle."
    },
    {
      "name": "Elephant",
      "emoji": "🐘",
      "info": "Elephants are the largest land animals."
    },
    {
      "name": "Tiger",
      "emoji": "🐯",
      "info": "Tigers have beautiful black stripes."
    },
    {
      "name": "Monkey",
      "emoji": "🐵",
      "info": "Monkeys love climbing trees."
    },
    {
      "name": "Rabbit",
      "emoji": "🐰",
      "info": "Rabbits have long ears."
    },
    {
      "name": "Bear",
      "emoji": "🐻",
      "info": "Bears enjoy honey and fruits."
    },
    {
      "name": "Horse",
      "emoji": "🐴",
      "info": "Horses can run very fast."
    },
    {
      "name": "Deer",
      "emoji": "🦌",
      "info": "Deer are gentle forest animals."
    },
    {
      "name": "Fox",
      "emoji": "🦊",
      "info": "Foxes are clever and quick."
    },
    {
      "name": "Panda",
      "emoji": "🐼",
      "info": "Pandas love eating bamboo."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        title: const Text("Animal World"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: animals.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: .95,
          ),
          itemBuilder: (context, index) {
            final animal = animals[index];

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
                            animal["emoji"]!,
                            style: const TextStyle(fontSize: 72),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            animal["name"]!,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            animal["info"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.pets),
                            label: const Text("I Learned This"),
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
                      animal["emoji"]!,
                      style: const TextStyle(fontSize: 54),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      animal["name"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        animal["info"]!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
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