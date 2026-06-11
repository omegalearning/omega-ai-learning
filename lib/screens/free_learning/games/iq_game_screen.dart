import 'package:flutter/material.dart';

class IqGameScreen extends StatelessWidget {
  const IqGameScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("IQ Challenge"),

        backgroundColor: Colors.white,

        surfaceTintColor: Colors.transparent,

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Find the Odd One",

              style: TextStyle(

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 30),

            Wrap(

              spacing: 14,

              runSpacing: 14,

              children: const [

                Chip(label: Text("🍎")),

                Chip(label: Text("🍌")),

                Chip(label: Text("🍇")),

                Chip(label: Text("🚗")),

              ],

            ),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                onPressed: () {},

                child: const Text(

                  "Submit",

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}