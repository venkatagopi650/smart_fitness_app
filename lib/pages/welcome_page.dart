import 'package:flutter/material.dart';
import '../common.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const Spacer(),
              const Text('Welcome To', style: TextStyle(fontSize: 18)),
              const Text('Smart Fitness',
                  style: TextStyle(
                      fontSize: 24, color: kBlue, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Track your Activities,\nAchieve your goals and\nLive a healthy life.',
                  textAlign: TextAlign.center),
              const Spacer(),
              BlueButton('Get Started', () => go(context, R.register)),
              const SizedBox(height: 8),
              OutlinedButton(
                  onPressed: () => goClear(context, R.dashboard),
                  child: const Text('Skip')),
            ]),
          ),
        ),
      );
}
