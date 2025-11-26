import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_testing/counter_app.dart';

void main() {
  group('Counter App Widget Tests', () {
    testWidgets('Counter starts at 0', (WidgetTester tester) async {
   
      await tester.pumpWidget(CounterApp());

      expect(find.text('Counter: 0'), findsOneWidget);
    });
    testWidgets('Increment button updates counter to 1', (WidgetTester tester) async {
      await tester.pumpWidget(CounterApp());

      await tester.tap(find.byKey(Key('incrementBtn')));
      await tester.pump();

    
      expect(find.text('Counter: 1'), findsOneWidget);
    });

    testWidgets('Multiple taps increment counter', (WidgetTester tester) async {
      await tester.pumpWidget(CounterApp());

      await tester.tap(find.byKey(Key('incrementBtn')));
      await tester.pump();
      await tester.tap(find.byKey(Key('incrementBtn')));
      await tester.pump();

      expect(find.text('Counter: 2'), findsOneWidget);
    });
  });
}
