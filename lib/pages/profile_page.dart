import 'package:flutter/material.dart';
import '../common.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Profile'), actions: [
          IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => go(context, R.settings)),
        ]),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: kBlue, borderRadius: BorderRadius.circular(10)),
            child: const Column(children: [
              CircleAvatar(radius: 30, child: Icon(Icons.person)),
              Text('Gopi', style: TextStyle(color: Colors.white, fontSize: 18)),
              Text('gopi@example.com', style: TextStyle(color: Colors.white)),
            ]),
          ),
          const SizedBox(height: 12),
          MenuTile(Icons.person, 'Personal Information', () => go(context, R.settings)),
          MenuTile(Icons.favorite_border, 'Health Information', () => go(context, R.heart)),
          MenuTile(Icons.emoji_events, 'My Achievements', () => go(context, R.goals)),
          MenuTile(Icons.star, 'My Badges', () => go(context, R.notifications)),
          MenuTile(Icons.settings, 'Settings', () => go(context, R.settings)),
          MenuTile(Icons.admin_panel_settings, 'Admin Dashboard', () => go(context, R.admin)),
        ]),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
