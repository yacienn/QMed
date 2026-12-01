import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:quiz/feature/auth/domain/repositories/token_store.dart';

class SecureTokenStore implements TokenStore {
  final FlutterSecureStorage _storage =
      const FlutterSecureStorage();

  Future<void> save(String token) async {
    await _storage.write(
      key: "token",
      value: token,
    );
  }

  Future<String?> read() async {
    return await _storage.read(key: "token");
  }

  Future<void> clear() async {
    await _storage.delete(key: "token");
  }
}
