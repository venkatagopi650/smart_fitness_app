import 'dart:async';
import 'package:flutter/material.dart';
import '../common.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) goReplace(context, R.welcome);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: GestureDetector(
          onTap: () => goReplace(context, R.welcome),
          child: const Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.directions_run, size: 120, color: kBlue),
              Text('Smart Fitness',
                  style: TextStyle(
                      fontSize: 28, color: kBlue, fontWeight: FontWeight.bold)),
              Text('Tracking System'),
              SizedBox(height: 8),
              Text('Track · Improve · Be Better'),
            ]),
          ),
        ),
      );
}
