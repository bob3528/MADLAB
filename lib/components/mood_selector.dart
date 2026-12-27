import 'package:flutter/material.dart';

// Stores the data for each mood
class MoodItem {
  final String emotion;
  final Color colour;

  const MoodItem(this.emotion, this.colour);
}

// StatefulWidget because the selected mood can change
class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  // List containing the available moods
  final List<MoodItem> _moods = const [
    MoodItem("Happy", Colors.greenAccent),
    MoodItem("Sad", Colors.blueAccent),
    MoodItem("Angry", Colors.redAccent),
    MoodItem("Tired", Colors.orangeAccent),
    MoodItem("Excited", Colors.purpleAccent),
  ];

  // ? allows the int to store null
  // null means no mood is currently selected
  int? _selectedIndex;

  // Receives the index of the selected mood
  void _selectMood(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Resets the selected mood
  void _clearMood() {
    setState(() {
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "How are you feeling?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        // Wrap prevents horizontal overflow
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,

          // Generates a widget for every mood in the list
          children: List.generate(_moods.length, (index) {
            final mood = _moods[index];

            // Checks whether this mood is selected
            final bool isSelected = _selectedIndex == index;

            return ChoiceChip(
              label: Text(mood.emotion),
              selected: isSelected,
              selectedColor: mood.colour,

              // Executes when the user selects a mood
              onSelected: (selected) {
                if (selected) {
                  _selectMood(index);
                } else {
                  _clearMood();
                }
              },
            );
          }),
        ),

        const SizedBox(height: 10),

        // Displays different widgets based on the selection
        if (_selectedIndex != null) ...[
          Text(
            "Current mood: ${_moods[_selectedIndex!].emotion}",
          ),

          TextButton(
            onPressed: _clearMood,
            child: const Text("Clear Mood"),
          ),
        ] else
          const Text("Tap a mood to select"),
      ],
    );
  }
}
