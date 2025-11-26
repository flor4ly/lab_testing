import 'package:flutter/material.dart';

class FastListDemo extends StatefulWidget {
  @override
  State<FastListDemo> createState() => _FastListDemoState();
}

class _FastListDemoState extends State<FastListDemo> {
  late List<int> cachedValues;

  @override
  void initState() {
    super.initState();
    print('Calculating values once at startup...');
    
    cachedValues = List.generate(1000, (i) {
      int value = 0;
      for (int j = 0; j < 10000; j++) {
        value += j;
      }
      return value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 9: Performance Demo')),
      body: ListView.builder(
        itemCount: 1000,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Item $index'),
            subtitle: Text('Value: ${cachedValues[index]}'),
          );
        },
      ),
    );
  }
}