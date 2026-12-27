import 'package:flutter/material.dart';

import 'screen/home.dart'; // able to access HomePage

void main() {
  runApp(const MyApp());
}

// StatefulWidget because the theme can change
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// Stores and manages the changing state of MyApp
class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light; // default theme

  // Method to switch between light and dark mode
  void _toggleTheme() {
    setState(() {
      // setState tells Flutter to rebuild the UI
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light(), // light theme settings
      darkTheme: ThemeData.dark(), // dark theme settings
      themeMode: _themeMode, // determines current theme

      home: HomePage(
        // returns true if current theme is dark
        isDarkMode: _themeMode == ThemeMode.dark,

        // passes the method instead of executing it
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
