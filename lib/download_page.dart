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

  // runs when the Estimate button is pressed
  void estimate() {
    double size = double.tryParse(sizeController.text) ?? 0;
    double speed = double.tryParse(speedController.text) ?? 0;
    double minutes = downloadMinutes(size, mbpsToMBps(speed));
    setState(() {
      result = '${minutes.toStringAsFixed(0)} minutes';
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
              decoration: const InputDecoration(labelText: 'File size (MB)'),
            ),
            const SizedBox(height: 12),

            // speed box
            TextField(
              controller: speedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Internet speed (Mbps)'),
            ),
            const SizedBox(height: 12),

            // estimate button
            ElevatedButton(
              onPressed: estimate,
              child: const Text('Estimate'),
            ),
            const SizedBox(height: 12),

            // result card
            Card(
              child: Text(result, style: const TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}