import 'package:flutter/material.dart';

class RewardStarWidget extends StatelessWidget {

  final int stars;

  const RewardStarWidget({

    super.key,

    required this.stars,

  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: List.generate(

        stars,

        (index) => const Padding(

          padding: EdgeInsets.only(right: 4),

          child: Icon(

            Icons.star,

            color: Colors.amber,

            size: 24,

          ),

        ),

      ),

    );

  }

}