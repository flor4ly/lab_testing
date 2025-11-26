import 'package:flutter_test/flutter_test.dart';
import 'package:lab_testing/user_profile.dart';

void main() {
  group('UserProfile Null Safety Tests', () {
    test('getDisplayName handles null profile', () {
      final user = UserManager();
      user.profile = null;
      expect(user.getDisplayName(), equals('UNKNOWN'));
    });

    test('getDisplayName handles null name', () {
      final user = UserManager();
      user.profile = UserProfile(name: null, email: 'test@example.com');
      expect(user.getDisplayName(), equals('UNKNOWN'));
    });

    test('getDisplayName works with valid data', () {
      final user = UserManager();
      user.profile = UserProfile(name: 'John Doe', email: 'john@example.com');
      expect(user.getDisplayName(), equals('JOHN DOE'));
    });
  });
}