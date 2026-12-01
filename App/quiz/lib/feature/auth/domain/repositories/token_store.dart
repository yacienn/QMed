abstract class TokenStore {
  Future<void> save(String token);
  Future<String?> read();
  Future<void> clear();
}
