import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_testing/login_screen.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    testWidgets('Shows required field errors when empty', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      await tester.tap(find.byKey(const Key('submitBtn')));
      await tester.pumpAndSettle();
      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('Shows invalid email error', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byKey(const Key('emailField')), 'invalidemail');
      await tester.enterText(find.byKey(const Key('passwordField')), 'password123');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('submitBtn')));
      await tester.pumpAndSettle();
      expect(find.text('Invalid email format'), findsOneWidget);
    });

    testWidgets('Successful login shows snackbar', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: LoginScreen()));
      await tester.enterText(find.byKey(const Key('emailField')), 'test@example.com');
      await tester.enterText(find.byKey(const Key('passwordField')), 'password123');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('submitBtn')));
      await tester.pumpAndSettle();
      expect(find.text('Login successful'), findsOneWidget);
    });
  });
}