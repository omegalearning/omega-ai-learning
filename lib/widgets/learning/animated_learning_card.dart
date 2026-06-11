import 'package:flutter/material.dart';

class AnimatedLearningCard extends StatefulWidget {
  final String title;
  final String emoji;
  final Color color;
  final VoidCallback? onTap;

  const AnimatedLearningCard({
    super.key,
    required this.title,
    required this.emoji,
    required this.color,
    this.onTap,
  });

  @override
  State<AnimatedLearningCard> createState() =>
      _AnimatedLearningCardState();
}

class _AnimatedLearningCardState
    extends State<AnimatedLearningCard>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {

    super.initState();

    controller = AnimationController(

      vsync: this,

      duration: const Duration(
        milliseconds: 350,
      ),

    );

    animation = Tween<double>(
      begin: 1,
      end: 1.08,
    ).animate(controller);

  }

  @override
  void dispose() {

    controller.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () async {

        await controller.forward();

        await controller.reverse();

        widget.onTap?.call();

      },

      child: ScaleTransition(

        scale: animation,

        child: Container(

          decoration: BoxDecoration(

            color: widget.color,

            borderRadius:
                BorderRadius.circular(24),

            boxShadow: [

              BoxShadow(

                color: widget.color.withValues(alpha:.35),

                blurRadius: 18,

              ),

            ],

          ),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Text(

                widget.emoji,

                style: const TextStyle(

                  fontSize: 54,

                ),

              ),

              const SizedBox(height: 16),

              Text(

                widget.title,

                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 22,

                  fontWeight: FontWeight.bold,

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}