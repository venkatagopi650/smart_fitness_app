import 'package:flutter/material.dart';
import '../common.dart';

class TrainersPage extends StatelessWidget {
  const TrainersPage({super.key});
  @override
  Widget build(BuildContext context) {
    final t = [
      ['Rahul Sharma', 'Strength Coach', '4.8'],
      ['Anita Sharma', 'Yoga Expert', '4.7'],
      ['Vikram Singh', 'Cardio Coach', '4.6'],
      ['Neha Patel', 'Nutrition Expert', '4.9'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Trainers')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final x in t)
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(x[0]),
              subtitle: Text(x[1]),
              trailing: Text('⭐ ${x[2]}'),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${x[0]} selected'))),
            ),
          ),
      ]),
      bottomNavigationBar: const AppBottomNav(3),
    );
  }
}
