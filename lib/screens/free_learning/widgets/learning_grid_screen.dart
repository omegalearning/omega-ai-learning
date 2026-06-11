import 'package:flutter/material.dart';

import '../../../models/learning_item_model.dart';
import 'learning_item_card.dart';

class LearningGridScreen extends StatelessWidget {
  final String title;
  final List<LearningItemModel> items;

  const LearningGridScreen({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: items.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: .95,
          ),

          itemBuilder: (_, index) {
            final item = items[index];

            return LearningItemCard(
              item: item,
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
                            item.emoji,
                            style: const TextStyle(fontSize: 72),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            item.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 24),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.school),
                              label: const Text(
                                "Awesome!",
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}