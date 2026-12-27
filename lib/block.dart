import 'package:flutter/material.dart';

class Block extends StatelessWidget {
  // 1. Constructor for creating reusable Block widgets
  const Block(
    this.title,
    this.image, {
    super.key,
    required this.colour, // Compulsory named parameter
    this.number = 0, // Optional named parameter, defaults to 0
  });

  // 2. Attributes that store the values from the constructor
  final String title;
  final String image;
  final Color colour;
  final int number;

  // 3. For every Stateless must have build() method
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: colour),
      child: Column(
        // vertical allignment
        crossAxisAlignment: CrossAxisAlignment.start, // left allignment
        children: [
          // displays the data received
          Image.asset(
            image,
            width: 50,
          ),
          const SizedBox(height: 10),
          Text(title),
          const SizedBox(height: 10),
          Text("$number"),
        ],
      ),
    );
  }
}
