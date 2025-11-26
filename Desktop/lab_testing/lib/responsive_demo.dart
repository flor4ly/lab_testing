import 'package:flutter/material.dart';

class ResponsiveDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < 500) {
      return Scaffold(
        appBar: AppBar(title: const Text('Small Phone')),
        body: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.red,
                child: const Center(
                  child: Text('Header', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.green,
                child: const Center(
                  child: Text('Content', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.blue,
                child: const Center(
                  child: Text('Footer', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
          ],
        ),
      );
    } else if (width < 900) {
      return Scaffold(
        appBar: AppBar(title: const Text('Large Phone')),
        body: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                color: Colors.red,
                child: const Center(
                  child: Text('Header', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Container(
                color: Colors.green,
                child: const Center(
                  child: Text('Content', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Tablet')),
        body: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.red,
                child: const Center(
                  child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.green,
                child: const Center(
                  child: Text('Content', style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}