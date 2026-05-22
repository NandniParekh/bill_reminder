import 'package:flutter/material.dart';

import 'screens/auth/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Reminder App',

      /// APP THEME
      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xFFF5F0D3),

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFAD9369)),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,

          elevation: 0,

          iconTheme: IconThemeData(color: Colors.black),

          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        fontFamily: 'Roboto',
      ),

      /// START SCREEN
      home: const SplashScreen(),
    );
  }
}
