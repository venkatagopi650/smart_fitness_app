import 'package:flutter/material.dart';
import '../common.dart';

class DietPage extends StatelessWidget {
  const DietPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Diet Plan')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          BlueButton('Add New Diet', () => ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Add new diet')))),
          const Card(child: ListTile(title: Text('Breakfast'), subtitle: Text('Oats with Fruits'), trailing: Text('350 kcal'))),
          const Card(child: ListTile(title: Text('Lunch'), subtitle: Text('Grilled chicken'), trailing: Text('450 kcal'))),
          const Card(child: ListTile(title: Text('Dinner'), subtitle: Text('Vegetable Salad'), trailing: Text('300 kcal'))),
          const Card(child: ListTile(title: Text('Snacks'), subtitle: Text('Protein Shake'), trailing: Text('150 kcal'))),
        ]),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
