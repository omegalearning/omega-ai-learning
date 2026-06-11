import 'package:flutter/material.dart';

import 'reward_star_widget.dart';
import 'voice_button.dart';
import 'xp_progress_widget.dart';

class KidsLearningLayout extends StatelessWidget {

  final String title;

  final Widget child;

  final String voiceText;

  final int xp;

  const KidsLearningLayout({

    super.key,

    required this.title,

    required this.child,

    required this.voiceText,

    this.xp = 25,

  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      floatingActionButton:
          VoiceButton(text: voiceText),

      appBar: AppBar(

        title: Text(title),

        backgroundColor: Colors.white,

        surfaceTintColor: Colors.transparent,

      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const RewardStarWidget(

              stars: 5,

            ),

            const SizedBox(height: 18),

            XpProgressWidget(

              xp: xp,

            ),

            const SizedBox(height: 20),

            Expanded(

              child: child,

            ),

          ],

        ),

      ),

    );

  }

}