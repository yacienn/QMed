import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';
import '../validation/auth_input_validation.dart';

class SignInUseCase {
  const SignInUseCase(this._repository);
  final AuthRepository _repository;
  Future<AuthResult> call(String userName, String password) async {
    final nameError = AuthInputValidation.username(userName);
    final passwordError = AuthInputValidation.password(password);
    if (nameError != null || passwordError != null) return AuthResult.failure(nameError ?? passwordError!);
    return _repository.signIn(userName.trim(), password);
  }
}
