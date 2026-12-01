class AuthSession {
  const AuthSession({required this.token, required this.userName});
  final String token;
  final String userName;
}

class AuthResult {
  const AuthResult.success({this.session}) : message = null, isSuccess = true;
  const AuthResult.failure(this.message) : session = null, isSuccess = false;
  final AuthSession? session;
  final String? message;
  final bool isSuccess;
}
