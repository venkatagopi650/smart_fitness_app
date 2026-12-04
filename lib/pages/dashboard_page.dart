import 'package:flutter/material.dart';
import '../common.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard'),
          centerTitle: true,
          actions: [
            IconButton(
                icon: const Icon(Icons.notifications_none),
                onPressed: () => go(context, R.notifications)),
          ],
        ),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: kBlue, borderRadius: BorderRadius.circular(10)),
            child: const Text('Good Morning 👋\nGopi',
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ),
          const SizedBox(height: 12),
          Row(children: [
            _stat(context, 'Calories', '330', R.progress),
            _stat(context, 'Workout', '45 min', R.workout),
            _stat(context, 'Distance', '3.25 km', R.progress),
          ]),
          const SizedBox(height: 12),
          MenuTile(Icons.flag, 'My Goals', () => go(context, R.goals)),
          MenuTile(Icons.favorite, 'Heart Rate', () => go(context, R.heart)),
          MenuTile(Icons.restaurant, 'Diet Plan', () => go(context, R.diet)),
          MenuTile(Icons.people, 'Trainers', () => go(context, R.trainers)),
          MenuTile(Icons.bar_chart, 'Progress', () => go(context, R.progress)),
        ]),
        bottomNavigationBar: const AppBottomNav(0),
      );

  Widget _stat(BuildContext c, String t, String v, String route) => Expanded(
        child: InkWell(
          onTap: () => go(c, route),
          child: Card(
              child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [Text(t), Text(v)]),
          )),
        ),
      );
}
