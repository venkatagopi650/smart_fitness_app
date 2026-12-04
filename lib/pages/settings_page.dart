import 'package:flutter/material.dart';
import '../common.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  void _msg(BuildContext c, String m) =>
      ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          MenuTile(Icons.person_outline, 'Account Settings', () => _msg(context, 'Account Settings')),
          MenuTile(Icons.lock_outline, 'Change Password', () => go(context, R.forgot)),
          MenuTile(Icons.shield_outlined, 'Privacy Policy', () => _msg(context, 'Privacy Policy')),
          MenuTile(Icons.help_outline, 'Help & Support', () => _msg(context, 'Help & Support')),
          MenuTile(Icons.info_outline, 'About Us', () => _msg(context, 'About Us')),
          MenuTile(Icons.logout, 'Logout', () => goClear(context, R.login), color: Colors.orange),
        ]),
        bottomNavigationBar: const AppBottomNav(3),
      );
}
