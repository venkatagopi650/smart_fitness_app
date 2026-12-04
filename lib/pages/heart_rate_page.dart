import 'package:flutter/material.dart';
import '../common.dart';

class HeartPage extends StatefulWidget {
  const HeartPage({super.key});
  @override
  State<HeartPage> createState() => _HeartPageState();
}

class _HeartPageState extends State<HeartPage> {
  int bpm = 72;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Heart Rate')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.favorite, color: Colors.red, size: 48),
            Text('$bpm',
                style:
                    const TextStyle(fontSize: 56, fontWeight: FontWeight.bold)),
            const Text('BPM'),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: BlueButton('Start Measurement', () {
                setState(() => bpm = 65 + DateTime.now().second % 25);
              }),
            ),
          ]),
        ),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
