import 'package:flutter/material.dart';

class CourseProgressCard extends StatelessWidget {
  final String title;
  final double progress;
  final VoidCallback? onTap;

  const CourseProgressCard({
    super.key,
    required this.title,
    required this.progress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final value = progress.clamp(0.0, 1.0);

    return Card(
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium,
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: value,
              ),
              const SizedBox(height: 8),
              Text(
                "${(value * 100).toStringAsFixed(0)}% Completed",
              ),
            ],
          ),
        ),
      ),
    );
  }
}