class AuthInputValidation {
  static String? username(String value) {
    final name = value.trim();
    if (name.length < 3 || name.length > 32) return 'Username must be 3–32 characters';
    if (name.contains(RegExp(r'\s'))) return 'Username cannot contain spaces';
    return null;
  }

  static String? newPassword(String value) {
    if (value.length < 12 || value.length > 128) return 'Password must be 12–128 characters';
    return null;
  }

  static String? password(String value) {
    if (value.isEmpty || value.length > 128) return 'Enter a valid password';
    return null;
  }
}
