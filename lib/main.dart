
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'common.dart';
import 'pages/splash_page.dart';
import 'pages/welcome_page.dart';
import 'pages/register_page.dart';
import 'pages/login_page.dart';
import 'pages/forgot_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/workout_page.dart';
import 'pages/live_tracking_page.dart';
import 'pages/goals_page.dart';
import 'pages/progress_page.dart';
import 'pages/heart_rate_page.dart';
import 'pages/diet_plan_page.dart';
import 'pages/trainers_page.dart';
import 'pages/notifications_page.dart';
import 'pages/profile_page.dart';
import 'pages/admin_dashboard_page.dart';
import 'pages/settings_page.dart';
import 'firestore_test.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirestoreTest.saveTestData();

  runApp(const SmartFitnessApp());
}

class SmartFitnessApp extends StatelessWidget {
  const SmartFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Fitness',
      theme: ThemeData(
        colorSchemeSeed: kBlue,
        useMaterial3: true,
      ),
      initialRoute: R.splash,
      routes: {
        R.splash: (_) => const SplashPage(),
        R.welcome: (_) => const WelcomePage(),
        R.register: (_) => const RegisterPage(),
        R.login: (_) => const LoginPage(),
        R.forgot: (_) => const ForgotPage(),
        R.dashboard: (_) => const DashboardPage(),
        R.workout: (_) => const WorkoutPage(),
        R.live: (_) => const LivePage(),
        R.goals: (_) => const GoalsPage(),
        R.progress: (_) => const ProgressPage(),
        R.heart: (_) => const HeartPage(),
        R.diet: (_) => const DietPage(),
        R.trainers: (_) => const TrainersPage(),
        R.notifications: (_) => const NotificationPage(),
        R.profile: (_) => const ProfilePage(),
        R.admin: (_) => const AdminPage(),
        R.settings: (_) => const SettingsPage(),
      },
    );
  }
}
