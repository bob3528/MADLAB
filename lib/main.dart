import 'package:flutter/material.dart';

import 'block.dart'; // able to use the standardised block

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void doSomething() {
    // method
    print("FreeKepci!");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // Scaffold provides appBar and body
        appBar: AppBar(
          leading: IconButton(
            onPressed: doSomething,
            icon: const Icon(Icons.menu),
          ),
          backgroundColor: const Color.fromARGB(255, 143, 67, 196),
          title: const Text("MyProfile"),
        ),

        // Main page layout: enable scrolling and centered the content
        body: const SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(
                top: 90,
                left: 20,
                right: 20,
                bottom: 30,
              ), // All side margin(test)
              child: ProfileHeader(), // runs ProfileHeader (pic)
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize
          .min, // Column uses only the vertical space required by children
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. Main Avatar
        ClipOval(
          child: Image.asset(
            'assets/images/Gopal_Pro.jpg', // use / instead of \
            width: 200,
            height: 200,
            fit: BoxFit.cover, // Won't distort pic
          ),
        ),
        const SizedBox(height: 10), // SizedBox creates gap
        // 2. Name
        const Text(
          "Gopal Varma",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),

        // 3. Image Tag with border colors
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            // Border with circular edge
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
              Text("Student", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 40),

        // 4. Bottom Cards Row ; There are 3 cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Block(
                "Hi Im Gopal",
                "assets/images/Gopal_Pro.jpg",
                colour: Color.fromARGB(255, 220, 251, 64),
                number: 19,
              ),
              Block(
                "I am THE Gopal Varma",
                "assets/images/Gopal_Pro.jpg",
                colour: Color.fromARGB(255, 42, 193, 47),
                number: 115,
              ),
              Block(
                "I dont have Aura, Aura have me",
                "assets/images/Gopal_Pro.jpg",
                colour: Color.fromARGB(255, 243, 79, 33),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
