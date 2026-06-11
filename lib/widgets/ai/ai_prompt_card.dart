import 'package:flutter/material.dart';

class AiPromptCard extends StatelessWidget {
  final String prompt;
  final VoidCallback? onTap;

  const AiPromptCard({
    super.key,
    required this.prompt,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(prompt),
      avatar: const Icon(Icons.auto_awesome),
      onPressed: onTap,
    );
  }
}