import 'dart:async';

import 'package:flutter/material.dart';

import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();

}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    Timer(

      const Duration(seconds: 3),

      (){

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (_) => const OnboardingScreen(),

          ),

        );

      },

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Container(

              height: 120,

              width: 120,

              decoration: BoxDecoration(

                color: Colors.deepPurple,

                borderRadius: BorderRadius.circular(30),

              ),

              child: const Icon(

                Icons.auto_awesome,

                color: Colors.white,

                size: 60,

              ),

            ),

            const SizedBox(height: 35),

            const Text(

              "OMKI",

              style: TextStyle(

                fontSize: 38,

                fontWeight: FontWeight.bold,

                letterSpacing: 2,

              ),

            ),

            const SizedBox(height: 10),

            const Text(

              "Learn • Build • Grow",

              style: TextStyle(

                fontSize: 18,

                color: Colors.grey,

              ),

            ),

            const SizedBox(height: 70),

            const CircularProgressIndicator(),

          ],

        ),

      ),

    );

  }

}