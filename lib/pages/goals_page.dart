import 'package:flutter/material.dart';
import '../common.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('My Goals'), actions: [
          IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Add goal')))),
        ]),
        body: ListView(padding: const EdgeInsets.all(16), children: const [
          Card(child: ListTile(title: Text('Step Goal 8,000 Steps'), trailing: Text('75%'))),
          Card(child: ListTile(title: Text('Weight Goal 65 kg'), trailing: Text('65%'))),
          Card(child: ListTile(title: Text('Workout Goal 5 days/week'), trailing: Text('80%'))),
        ]),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
