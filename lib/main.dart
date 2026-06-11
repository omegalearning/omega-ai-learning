import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const OMKIApp());
}

class OMKIApp extends StatelessWidget {
  const OMKIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OMKI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      themeMode: ThemeMode.light,
      home: const SplashScreen(),
    );
  }
}