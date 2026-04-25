import 'package:flutter/material.dart';
import 'package:pro_test/splashscreen.dart';

void main() {
  runApp(const EliteTaskApp());
}

class EliteTaskApp extends StatelessWidget {
  const EliteTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Elite Task Manager',

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF141419),

        primaryColor: const Color(0xFFFF4B2B),

        cardColor: const Color(0xFF1D1D23),

        textTheme: const TextTheme(
          displayLarge: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white
          ),
          titleMedium: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white
          ),
          bodyMedium: TextStyle(
              fontSize: 14,
              color: Colors.grey
          ),
        ),

        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFF4B2B),
          foregroundColor: Colors.white,
          elevation: 5,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: const SplashScreen(),
    );
  }
}