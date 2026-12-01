import 'package:flutter/material.dart';

import 'calculator.dart';

class DownloadPage extends StatefulWidget {
  const DownloadPage({super.key});

  @override
  State<DownloadPage> createState() => _DownloadPageState();
}

class _DownloadPageState extends State<DownloadPage> {
  // read what the user typed in the boxes
  final sizeController = TextEditingController();
  final speedController = TextEditingController();

  // text shown in the result card
  String result = 'Enter the values and press Estimate';

  // chosen units
  String sizeUnit = 'MB';
  String speedUnit = 'Mbps';

  // runs when the Estimate button is pressed
  void estimate() {
    double size = double.tryParse(sizeController.text) ?? 0;
    double speed = double.tryParse(speedController.text) ?? 0;
    // change everything to MB and MB/s before calculating
    if (sizeUnit == 'GB') {
      size = gbToMb(size);
    }
    if (speedUnit == 'Mbps') {
      speed = mbpsToMBps(speed);
    }
    double minutes = downloadMinutes(size, speed);
    // minutes if less than an hour, otherwise hours
    setState(() {
      if (minutes < 60) {
        result = '${minutes.toStringAsFixed(0)} minutes';
      } else {
        result = '${(minutes / 60).toStringAsFixed(1)} hours';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Download Time')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // file size box
            TextField(
              controller: sizeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'File size'),
            ),
            const SizedBox(height: 12),

            // size unit dropdown
            DropdownButton<String>(
              value: sizeUnit,
              items: const [
                DropdownMenuItem(value: 'MB', child: Text('MB')),
                DropdownMenuItem(value: 'GB', child: Text('GB')),
              ],
              onChanged: (value) {
                setState(() {
                  sizeUnit = value!;
                });
              },
            ),

            // speed box
            TextField(
              controller: speedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Internet speed'),
            ),
            const SizedBox(height: 12),

            // speed unit radio buttons
            RadioGroup<String>(
              groupValue: speedUnit,
              onChanged: (value) {
                setState(() {
                  speedUnit = value!;
                });
              },
              child: const Row(
                children: [
                  Radio<String>(value: 'Mbps'),
                  Text('Mbps'),
                  Radio<String>(value: 'MB/s'),
                  Text('MB/s'),
                ],
              ),
            ),

            // estimate button
            ElevatedButton(onPressed: estimate, child: const Text('Estimate')),
            const SizedBox(height: 12),

            // result card
            Card(child: Text(result, style: const TextStyle(fontSize: 20))),
          ],
        ),
      ),
    );
  }
}
