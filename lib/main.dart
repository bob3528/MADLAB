import 'package:flutter/material.dart';

import 'screen/home.dart';
import 'screen/settings.dart'; // access the second screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  // keeps track of which page is currently selected
  int _selectedIndex = 0; // 0 = Home, 1 = Rocket

  // switches between light and dark mode
  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  // receives the index of the navigation button pressed
  void _onNavigationTapped(int index) {
    setState(() {
      _selectedIndex = index; // updates the current page
    });
  }

  // reusable private method that returns the navigation bar
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex, // highlights selected button
      onTap: _onNavigationTapped, // passes index when tapped

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.rocket),
          label: 'Rocket',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,

      // ternary operator determines which page to display
      // if index is 0, show HomePage, otherwise SettingsScreen
      home: _selectedIndex == 0
          ? HomePage(
              isDarkMode: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              bottomNavigationBar: _bottomNavigationBar(),
            )
          : SettingsScreen(
              bottomNavigationBar: _bottomNavigationBar(),
            ),
    );
  }
}
