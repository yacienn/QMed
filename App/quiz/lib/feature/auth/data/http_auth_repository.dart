import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quiz/core/api/api_config.dart';
import 'package:quiz/feature/auth/domain/entities/auth_result.dart';
import 'package:quiz/feature/auth/domain/repositories/auth_repository.dart';

class HttpAuthRepository implements AuthRepository {
  HttpAuthRepository({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;

  @override
  Future<AuthResult> signIn(String userName, String password) => _send('/sign_in', userName, password, signingUp: false);

  @override
  Future<AuthResult> signUp(String userName, String password) => _send('/sign_up', userName, password, signingUp: true);

  Future<AuthResult> _send(String path, String userName, String password, {required bool signingUp}) async {
    try {
      final response = await _client.post(
        Uri.parse('${ApiConfig.httpBase}$path'),
        headers: const {'content-type': 'application/json'},
        body: jsonEncode({'userName': userName.trim(), 'password': password}),
      ).timeout(const Duration(seconds: 12));
      if ((signingUp && response.statusCode == 201) || (!signingUp && response.statusCode == 200)) {
        if (signingUp) return const AuthResult.success();
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        final user = body['user'] as Map<String, dynamic>;
        final token = body['token'];
        final name = user['userName'];
        if (token is! String || token.isEmpty || name is! String) {
          return const AuthResult.failure('The server returned an invalid response.');
        }
        return AuthResult.success(session: AuthSession(token: token, userName: name));
      }
      if (signingUp && response.statusCode == 409) return const AuthResult.failure('Username is unavailable.');
      if (!signingUp && response.statusCode == 401) return const AuthResult.failure('Invalid username or password.');
      return AuthResult.failure(signingUp ? 'Could not create account. Check your details.' : 'Could not sign in. Try again.');
    } catch (_) {
      return const AuthResult.failure('Could not reach the server. Check your connection and try again.');
    }
  }
}
