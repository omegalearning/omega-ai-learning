import 'package:flutter/material.dart';

class AiTypingIndicator extends StatelessWidget {
  const AiTypingIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12,
      ),
      child: Row(
        children: [
          SizedBox(width: 12),
          SizedBox(
            width: 8,
            height: 8,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
          SizedBox(width: 10),
          Text("AI is thinking..."),
        ],
      ),
    );
  }
}