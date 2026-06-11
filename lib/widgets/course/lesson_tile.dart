import 'package:flutter/material.dart';

class LessonTile extends StatelessWidget {
  final String title;
  final String duration;
  final bool completed;
  final VoidCallback? onTap;

  const LessonTile({
    super.key,
    required this.title,
    required this.duration,
    required this.completed,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        completed
            ? Icons.check_circle
            : Icons.play_circle_fill,
      ),
      title: Text(title),
      subtitle: Text(duration),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
      ),
    );
  }
}