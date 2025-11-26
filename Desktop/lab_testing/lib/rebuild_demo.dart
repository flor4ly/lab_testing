
import 'package:flutter/material.dart';

class RebuildDemo extends StatefulWidget {
  @override
  State<RebuildDemo> createState() => _RebuildDemoState();
}

class _RebuildDemoState extends State<RebuildDemo> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 6: Rebuild Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CounterDisplay(counter: counter),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => counter++),
              child: const Text('Increment'),
            ),
            const SizedBox(height: 20),
            const HeavyBox(),
          ],
        ),
      ),
    );
  }
}

class CounterDisplay extends StatelessWidget {
  final int counter;
  const CounterDisplay({required this.counter});

  @override
  Widget build(BuildContext context) {
    print('CounterDisplay rebuilding');
    return Text('Count: $counter', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold));
  }
}

class HeavyBox extends StatelessWidget {
  const HeavyBox();

  @override
  Widget build(BuildContext context) {
    print('HeavyBox rebuilding');
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(10)),
      child: const Center(child: Text('Heavy Widget', style: TextStyle(color: Colors.white))),
    );
  }
}
