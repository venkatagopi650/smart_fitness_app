import 'package:flutter/material.dart';
import '../common.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});
  @override
  Widget build(BuildContext context) {
    final bars = [5, 6, 8, 6, 8, 7, 7.0];
    return Scaffold(
      appBar: AppBar(title: const Text('Progress'), actions: [
        IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => go(context, R.settings)),
      ]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Text('Steps  6,432 avg')),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final b in bars)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      height: b * 20,
                      color: kBlue,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(children: const [
            Expanded(child: Card(child: ListTile(title: Text('Calories'), subtitle: Text('2,350 Kcal')))),
            Expanded(child: Card(child: ListTile(title: Text('Distance'), subtitle: Text('12.5 km')))),
          ]),
          BlueButton('Heart Rate', () => go(context, R.heart)),
        ]),
      ),
      bottomNavigationBar: const AppBottomNav(3),
    );
  }
}
