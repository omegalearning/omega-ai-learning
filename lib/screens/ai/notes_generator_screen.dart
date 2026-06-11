import 'package:flutter/material.dart';

class NotesGeneratorScreen extends StatelessWidget {
  const NotesGeneratorScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("AI Notes"),

        backgroundColor: Colors.white,

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const TextField(

              maxLines: 5,

              decoration: InputDecoration(

                hintText: "Paste topic here...",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {},

                child: const Text(

                  "Generate Notes",

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}