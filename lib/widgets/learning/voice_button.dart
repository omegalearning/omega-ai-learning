import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VoiceButton extends StatelessWidget {

  final String text;

  const VoiceButton({

    super.key,

    required this.text,

  });

  @override
  Widget build(BuildContext context) {

    return FloatingActionButton(

      backgroundColor: Colors.deepPurple,

      child: const Icon(

        Icons.volume_up,

      ),

      onPressed: () async {

        final tts = FlutterTts();

        await tts.setLanguage("en-US");

        await tts.setPitch(1);

        await tts.speak(text);

      },

    );

  }

}