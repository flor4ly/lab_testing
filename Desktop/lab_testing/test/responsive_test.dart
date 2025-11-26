import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_testing/responsive_demo.dart';

void main() {
  group('Responsive Tests', () {
    testWidgets('Small phone renders', (WidgetTester tester) async {
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
      tester.binding.window.physicalSizeTestValue = const Size(400, 800);

      await tester.pumpWidget(MaterialApp(home: ResponsiveDemo()));

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.text('Header'), findsOneWidget);
      expect(find.text('Content'), findsOneWidget);
      expect(find.text('Footer'), findsOneWidget);
    });

    testWidgets('Large phone renders', (WidgetTester tester) async {
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
      tester.binding.window.physicalSizeTestValue = const Size(600, 1000);

      await tester.pumpWidget(MaterialApp(home: ResponsiveDemo()));

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.text('Header'), findsOneWidget);
      expect(find.text('Content'), findsOneWidget);
    });

    testWidgets('Tablet renders', (WidgetTester tester) async {
      addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
      tester.binding.window.physicalSizeTestValue = const Size(1000, 1200);

      await tester.pumpWidget(MaterialApp(home: ResponsiveDemo()));

      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}