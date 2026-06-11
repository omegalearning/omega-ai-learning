import 'package:flutter/material.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("AI Study Assistant"),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [

                _message(
                  true,
                  "Explain Flutter in simple words.",
                ),

                _message(
                  false,
                  "Flutter is Google's UI toolkit for building beautiful cross-platform applications.",
                ),

              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,

            child: Row(

              children: [

                const Expanded(

                  child: TextField(

                    decoration: InputDecoration(

                      hintText: "Ask anything...",

                      border: OutlineInputBorder(),

                    ),

                  ),

                ),

                const SizedBox(width: 12),

                FloatingActionButton(

                  onPressed: () {},

                  child: const Icon(Icons.send),

                ),

              ],

            ),

          ),

        ],
      ),
    );
  }

  Widget _message(bool user, String text) {
    return Align(
      alignment:
          user ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.only(bottom: 14),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: user
              ? Colors.deepPurple
              : Colors.white,

          borderRadius: BorderRadius.circular(18),
        ),

        child: Text(
          text,
          style: TextStyle(
            color: user
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }
}