abstract class AuthService {
  Future<String> signIn(String email, String password);
}

class AuthLogic {
  final AuthService _authService;
  AuthLogic(this._authService);

  Future<bool> login(String email, String password) async {
    try {
      final token = await _authService.signIn(email, password);
      return token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
