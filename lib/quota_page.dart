import 'package:flutter/material.dart';
import 'calculator.dart';

class QuotaPage extends StatefulWidget {
  const QuotaPage({super.key});

  @override
  State<QuotaPage> createState() => _QuotaPageState();
}

class _QuotaPageState extends State<QuotaPage> {
  final planController = TextEditingController(); // monthly quota box
  String unit = 'GB'; // GB or MB
  bool midCycle = false; // checkbox ticked or not
  int today = 1; // which day of the 30 days
  final usedController = TextEditingController();
  String result = 'Press Calculate';

  // runs when Calculate is pressed
  void calculate() {
    double plan = double.tryParse(planController.text) ?? 0;
    int day = 0;
    double used = 0;
    if (midCycle) {
      day = today;
      used = double.tryParse(usedController.text) ?? 0;
    }

    int left = daysLeft(day);
    double remaining = gbLeft(plan, used);
    double perDay = gbPerDay(remaining, left);
    bool warning = willFinishEarly(used, day, perDay);

    // show in MB if picked
    if (unit == 'MB') {
      remaining = gbToMb(remaining);
      perDay = gbToMb(perDay);
    }

    setState(() {
      result = '$left days left\n'
          '${remaining.toStringAsFixed(1)} $unit left\n'
          '${perDay.toStringAsFixed(1)} $unit per day';
      if (warning) {
        result = '$result\nWarning: your quota will finish early!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quota Planner')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          TextField(
            controller: planController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Monthly quota (GB)'),
          ),

          // GB or MB
          RadioGroup<String>(
            groupValue: unit,
            onChanged: (value) {
              setState(() {
                unit = value!;
              });
            },
            child: const Row(
              children: [
                Radio<String>(value: 'GB'),
                Text('GB'),
                Radio<String>(value: 'MB'),
                Text('MB'),
              ],
            ),
          ),

          // middle of cycle checkbox
          CheckboxListTile(
            title: const Text('I am in the middle of my 30 days'),
            value: midCycle,
            onChanged: (value) {
              setState(() {
                midCycle = value!;
              });
            },
          ),

          // day dropdown (only if ticked)
          if (midCycle)
            DropdownButton<int>(
              value: today,
              items: [
                for (int i = 1; i <= 30; i++)
                  DropdownMenuItem(value: i, child: Text('Day $i')),
              ],
              onChanged: (value) {
                setState(() {
                  today = value!;
                });
              },
            ),

          // used box (only if ticked)
          if (midCycle)
            TextField(
              controller: usedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Used so far (GB)'),
            ),

          const SizedBox(height: 12),

          // calculate button
          ElevatedButton(
            onPressed: calculate,
            child: const Text('Calculate'),
          ),

          // result card
          Card(
            child: Text(result, style: const TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}