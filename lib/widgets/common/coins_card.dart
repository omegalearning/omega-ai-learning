import 'package:flutter/material.dart';

class CoinsCard extends StatelessWidget {

  final int coins;

  const CoinsCard({

    super.key,

    required this.coins,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.amber,

        borderRadius: BorderRadius.circular(20),

      ),

      child: Column(

        children: [

          const Icon(

            Icons.monetization_on,

            color: Colors.white,

            size: 40,

          ),

          const SizedBox(height: 12),

          Text(

            "$coins",

            style: const TextStyle(

              color: Colors.white,

              fontSize: 28,

              fontWeight: FontWeight.bold,

            ),

          ),

          const Text(

            "Coins",

            style: TextStyle(

              color: Colors.white,

            ),

          ),

        ],

      ),

    );

  }

}