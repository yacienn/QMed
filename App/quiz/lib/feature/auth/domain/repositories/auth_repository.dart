import '../entities/auth_result.dart';

abstract class AuthRepository {
  Future<AuthResult> signIn(String userName, String password);
  Future<AuthResult> signUp(String userName, String password);
}
