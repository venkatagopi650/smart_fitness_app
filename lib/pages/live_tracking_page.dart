import 'dart:async';
import 'package:flutter/material.dart';
import '../common.dart';

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  int seconds = 0;
  bool running = true;
  Timer? t;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (running) setState(() => seconds++);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  String get time {
    String p(int n) => n.toString().padLeft(2, '0');
    return '${p(seconds ~/ 3600)}:${p(seconds % 3600 ~/ 60)}:${p(seconds % 60)}';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Live Tracking'),
          centerTitle: true,
          actions: [
            IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => go(context, R.settings)),
          ],
        ),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(running ? 'Running' : 'Paused'),
            Text(time,
                style:
                    const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton.filled(
                  onPressed: () => setState(() => running = !running),
                  icon: Icon(running ? Icons.pause : Icons.play_arrow)),
              const SizedBox(width: 24),
              IconButton.filled(
                  onPressed: () => goReplace(context, R.progress),
                  icon: const Icon(Icons.stop)),
            ]),
          ]),
        ),
        bottomNavigationBar: const AppBottomNav(2),
      );
}
