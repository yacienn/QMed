import 'package:flutter/foundation.dart';

class ApiConfig {
  ApiConfig._();

  // Set per build: --dart-define=API_BASE_URL=https://api.example.com
  // Local Android emulator default; use an explicit URL for other targets.
  static const String _base = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  static Uri get baseUri {
    final uri = Uri.tryParse(_base);
    if (uri == null || !uri.hasAuthority || uri.host.isEmpty) {
      throw StateError('API_BASE_URL must be an absolute HTTP(S) URL');
    }
    if (uri.scheme != 'https' && !(kDebugMode && uri.scheme == 'http')) {
      throw StateError('Release builds require HTTPS for API_BASE_URL');
    }
    return uri;
  }

  static String get httpBase => baseUri.toString().replaceFirst(RegExp(r'/$'), '');
  static Uri get websocketUri => baseUri.replace(
        scheme: baseUri.scheme == 'https' ? 'wss' : 'ws',
      );
}
