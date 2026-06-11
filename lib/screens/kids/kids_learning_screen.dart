import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/kids_provider.dart';

class KidsLearningScreen extends StatefulWidget {
  const KidsLearningScreen({super.key});

  @override
  State<KidsLearningScreen> createState() =>
      _KidsLearningScreenState();
}

class _KidsLearningScreenState
    extends State<KidsLearningScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<KidsProvider>().loadLessons();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<KidsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kids Learning",
        ),
      ),
      body: provider.loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : provider.lessons.isEmpty
              ? const Center(
                  child: Text(
                    "No lessons available",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.lessons.length,
                  itemBuilder: (context, index) {
                    final lesson = provider.lessons[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            lesson.title.isNotEmpty
                                ? lesson.title[0]
                                : "?",
                          ),
                        ),
                        title: Text(
                          lesson.title,
                        ),
                        subtitle: Text(
                          lesson.subtitle,
                        ),
                        trailing: lesson.locked
                            ? const Icon(
                                Icons.lock,
                              )
                            : SizedBox(
                                width: 70,
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${lesson.xp} XP",
                                      style: const TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    LinearProgressIndicator(
                                      value: lesson.progress,
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    );
                  },
                ),
    );
  }
}