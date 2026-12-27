import 'package:flutter/material.dart';

import '../components/block.dart';
import '../components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;

  // stores the navigation bar passed from main.dart
  final Widget bottomNavigationBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.bottomNavigationBar,
  });

  void doSomething() {
    print("FreeKepci!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold provides AppBar and body
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        backgroundColor: const Color.fromARGB(255, 143, 67, 196),
        title: const Text("MyProfile"),

        // actions places widgets on the right side of AppBar
        actions: [
          IconButton(
            // condition ? if true : if false
            // shows sun in dark mode and moon in light mode
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),

            // calls the method passed from main.dart when pressed
            onPressed: onToggleTheme,
          ),
        ],
      ),

      // Allows vertical scrolling and centres content
      body: const SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(
              top: 90,
              left: 20,
              right: 20,
              bottom: 30,
            ),
            child: ProfileHeader(),
          ),
        ),
      ),
      // displays navigation bar at the bottom of the screen
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. Main Avatar
        ClipOval(
          child: Image.asset(
            'assets/images/Gopal_Pro.jpg',
            width: 200,
            height: 200,
            fit: BoxFit.cover, // maintains image proportions
          ),
        ),

        const SizedBox(height: 10),

        // 2. Name
        const Text(
          "Gopal",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        // 3. Student Tag
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 116, 105, 132),
            borderRadius: BorderRadius.circular(88.888),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.school,
                size: 17,
                color: Color.fromARGB(255, 237, 235, 236),
              ),
              SizedBox(width: 4),
              Text(
                "Student",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),

        // 4. Mood Selector
        // Reusable StatefulWidget that manages mood selection - Agent
        const MoodSelector(),

        const SizedBox(height: 40),

        // 5. Bottom Cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          // Wrap moves cards to the next row if there is no space
          child: const Wrap(
            spacing: 20, // horizontal gap
            runSpacing: 20, // vertical gap
            alignment: WrapAlignment.center,
            children: [
              Block(
                "Hi Im Gopal",
                "assets/images/Gopal_Pro.jpg",
                colour: Colors.purpleAccent,
                number: 19,
              ),
              Block(
                "Gopal Varma",
                "assets/images/Gopal_Pro.jpg",
                colour: Colors.green,
              ),
              Block(
                "Student",
                "assets/images/Gopal_Pro.jpg",
                colour: Colors.blue,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
