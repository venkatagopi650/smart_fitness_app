import 'package:flutter/material.dart';
import '../common.dart';

class WorkoutPage extends StatelessWidget {
  const WorkoutPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = ['Full Body Workout', 'Upper Body', 'Lower Body', 'Abs Workout'];
    return Scaffold(
      appBar: AppBar(title: const Text('Workout'), centerTitle: true, actions: [
        IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => go(context, R.goals)),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final w in items)
          Card(
            child: ListTile(
              title: Text(w),
              subtitle: const Text('45 min'),
              trailing: IconButton(
                  icon: const Icon(Icons.play_circle_fill),
                  onPressed: () => go(context, R.live)),
            ),
          ),
        OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add workout'))),
            icon: const Icon(Icons.add),
            label: const Text('Addition workout')),
      ]),
      bottomNavigationBar: const AppBottomNav(1),
    );
  }
}
