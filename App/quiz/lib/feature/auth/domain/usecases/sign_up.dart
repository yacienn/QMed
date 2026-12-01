import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';
import '../validation/auth_input_validation.dart';

class SignUpUseCase {
  const SignUpUseCase(this._repository);
  final AuthRepository _repository;
  Future<AuthResult> call(String userName, String password) async {
    final nameError = AuthInputValidation.username(userName);
    final passwordError = AuthInputValidation.newPassword(password);
    if (nameError != null || passwordError != null) return AuthResult.failure(nameError ?? passwordError!);
    return _repository.signUp(userName.trim(), password);
  }
}
