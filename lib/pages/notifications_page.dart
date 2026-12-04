import 'package:flutter/material.dart';
import '../common.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Notification')),
        body: ListView(children: [
          ListTile(leading: const Icon(Icons.fitness_center), title: const Text('Workout Reminder'), subtitle: const Text('Time for your daily workout'), onTap: () => go(context, R.workout)),
          ListTile(leading: const Icon(Icons.emoji_events), title: const Text('Goal Achieved'), subtitle: const Text('You reached 8,000 steps today!'), onTap: () => go(context, R.goals)),
          const ListTile(leading: Icon(Icons.water_drop), title: Text('Water Reminder'), subtitle: Text("Don't forget to drink water!")),
          const ListTile(leading: Icon(Icons.military_tech), title: Text('New Badge'), subtitle: Text('Congratulations you earned a new badge.')),
          ListTile(leading: const Icon(Icons.bar_chart), title: const Text('Weekly Report'), subtitle: const Text('Your weekly fitness report is ready'), onTap: () => go(context, R.progress)),
        ]),
      );
}
