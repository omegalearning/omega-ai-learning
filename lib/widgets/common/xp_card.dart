import 'package:flutter/material.dart';

class XpCard extends StatelessWidget {

  final int xp;

  const XpCard({

    super.key,

    required this.xp,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.deepPurple,

        borderRadius: BorderRadius.circular(20),

      ),

      child: Column(

        children: [

          const Icon(

            Icons.auto_awesome,

            color: Colors.white,

            size: 40,

          ),

          const SizedBox(height: 12),

          Text(

            "$xp XP",

            style: const TextStyle(

              color: Colors.white,

              fontSize: 28,

              fontWeight: FontWeight.bold,

            ),

          ),

        ],

      ),

    );

  }

}