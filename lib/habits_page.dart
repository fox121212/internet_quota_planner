import 'package:flutter/material.dart';

class HabitsPage extends StatefulWidget {
  const HabitsPage({super.key});

  @override
  State<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends State<HabitsPage> {
  // ticked or not for each habit
  bool streaming = false;
  bool gaming = false;
  bool social = false;
  bool updates = false;
  bool downloads = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usage Habits')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('What do you use the internet for?',
              style: TextStyle(fontSize: 18)),

          // the 5 checkboxes
          CheckboxListTile(
            title: const Text('Video streaming'),
            value: streaming,
            onChanged: (value) {
              setState(() {
                streaming = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text('Online gaming'),
            value: gaming,
            onChanged: (value) {
              setState(() {
                gaming = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text('Social media'),
            value: social,
            onChanged: (value) {
              setState(() {
                social = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text('Game and app updates'),
            value: updates,
            onChanged: (value) {
              setState(() {
                updates = value!;
              });
            },
          ),
          CheckboxListTile(
            title: const Text('Big downloads'),
            value: downloads,
            onChanged: (value) {
              setState(() {
                downloads = value!;
              });
            },
          ),

          // tips card
          Card(
            child: Column(
              children: [
                const Text('Tips:', style: TextStyle(fontSize: 18)),
                if (streaming) const Text('Set YouTube to 480p to save data'),
                if (gaming) const Text('Gaming uses little data, but voice chat adds more'),
                if (social) const Text('Turn off auto-play videos on social media'),
                if (updates) const Text('Turn off automatic updates and update on Wi-Fi only when needed'),
                if (downloads) const Text('Use the Download page to check how much of your quota a file uses'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}