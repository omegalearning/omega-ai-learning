import 'package:flutter/material.dart';

class XpProgressWidget extends StatelessWidget {

  final int xp;

  const XpProgressWidget({

    super.key,

    required this.xp,

  });

  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(

          "XP : $xp",

          style: const TextStyle(

            fontWeight: FontWeight.bold,

          ),

        ),

        const SizedBox(height: 8),

        LinearProgressIndicator(

          value: xp / 100,

          borderRadius:
              BorderRadius.circular(20),

          minHeight: 10,

        ),

      ],

    );

  }

}