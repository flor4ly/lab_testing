import 'package:flutter_test/flutter_test.dart';
import 'package:lab_testing/auth_service.dart';

class MockAuthService implements AuthService {
  String? mockToken;
  bool shouldFail = false;

  @override
  Future<String> signIn(String email, String password) async {
    if (shouldFail) {
      throw Exception('Login failed');
    }
    return mockToken ?? 'valid_token_123';
  }
}

void main() {
  group('AuthLogic Tests', () {
    late AuthLogic authLogic;
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
      authLogic = AuthLogic(mockAuthService);
    });

    test('login returns true on success', () async {
      mockAuthService.mockToken = 'token_success';
      final result = await authLogic.login('test@example.com', 'password123');
      expect(result, isTrue);
    });

    test('login returns false on failure', () async {
      mockAuthService.shouldFail = true;
      final result = await authLogic.login('test@example.com', 'wrongpass');
      expect(result, isFalse);
    });

    test('login with empty token returns false', () async {
      mockAuthService.mockToken = '';
      final result = await authLogic.login('test@example.com', 'password123');
      expect(result, isFalse);
    });
  });
}