import 'package:flutter/material.dart';

const kBlue = Color(0xFF2B2BF0);

class R {
  static const splash = '/';
  static const welcome = '/welcome';
  static const register = '/register';
  static const login = '/login';
  static const forgot = '/forgot';
  static const dashboard = '/dashboard';
  static const workout = '/workout';
  static const live = '/live';
  static const goals = '/goals';
  static const progress = '/progress';
  static const heart = '/heart';
  static const diet = '/diet';
  static const trainers = '/trainers';
  static const notifications = '/notifications';
  static const profile = '/profile';
  static const admin = '/admin';
  static const settings = '/settings';
}


// ---------- shared widgets ----------
void go(BuildContext c, String route) => Navigator.pushNamed(c, route);
void goReplace(BuildContext c, String route) =>
    Navigator.pushReplacementNamed(c, route);
void goClear(BuildContext c, String route) =>
    Navigator.pushNamedAndRemoveUntil(c, route, (_) => false);

class BlueButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const BlueButton(this.text, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: kBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6))),
          onPressed: onTap,
          child: Text(text),
        ),
      );
}

class Field extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;
  const Field(this.hint, this.icon, {this.obscure = false, super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: TextField(
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
      );
}

/// Bottom nav: Home / Workout / Track / Profile
class AppBottomNav extends StatelessWidget {
  final int index;
  const AppBottomNav(this.index, {super.key});
  @override
  Widget build(BuildContext context) {
    const routes = [R.dashboard, R.workout, R.live, R.profile];
    return BottomNavigationBar(
      currentIndex: index,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: kBlue,
      unselectedItemColor: Colors.black,
      onTap: (i) {
        if (i != index) goReplace(context, routes[i]);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center), label: 'Workout'),
        BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Track'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}

class MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  const MenuTile(this.icon, this.title, this.onTap, {this.color, super.key});
  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon, color: color),
          title: Text(title, style: TextStyle(color: color)),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );
}

