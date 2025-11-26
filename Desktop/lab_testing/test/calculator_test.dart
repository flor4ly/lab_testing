import 'package:flutter_test/flutter_test.dart';

class Calculator {
  int add(int a, int b) => a + b;
}

void main() {
  group('Calculator.add()', () {
    late Calculator calculator;

    setUp(() {
      calculator = Calculator();
    });

    test('adds positive numbers correctly', () {
      int a = 5;
      int b = 3;

      int result = calculator.add(a, b);

      expect(result, equals(8));
    });

    test('adds negative numbers correctly', () {
      int result = calculator.add(-5, -3);
      expect(result, equals(-8));
    });

    test('adds zero correctly', () {
      int result = calculator.add(0, 5);
      expect(result, equals(5));
    });

    test('adds mixed positive and negative', () {
      int result = calculator.add(10, -5);
      expect(result, equals(5));
    });

    test('adds two zeros', () {
      int result = calculator.add(0, 0);
      expect(result, equals(0));
    });
  });
}
