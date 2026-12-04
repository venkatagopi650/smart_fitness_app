import 'package:flutter/material.dart';
import '../common.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard'), actions: [
          IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () => go(context, R.notifications)),
        ]),
        body: GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16),
          children: const [
            Card(child: Center(child: Text('Users\n1,245\nTotal Users', textAlign: TextAlign.center))),
            Card(child: Center(child: Text('Workouts\n324\nTotal workouts', textAlign: TextAlign.center))),
            Card(child: Center(child: Text('Plans\n56\nTotal plans', textAlign: TextAlign.center))),
            Card(child: Center(child: Text('Reports\n87\nTotal Reports', textAlign: TextAlign.center))),
          ],
        ),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
