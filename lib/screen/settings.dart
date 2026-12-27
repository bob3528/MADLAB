import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  // receives the navigation bar from main.dart
  final Widget bottomNavigationBar;

  const SettingsScreen({
    super.key,
    required this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // temporary content for the second page
      body: const Center(
        child: Text("Fill up this page later"),
      ),

      // displays the navigation bar
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
