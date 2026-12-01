import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:quiz/core/api/api_config.dart';
import 'package:quiz/feature/game/data/websocket/ws_types.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SocketService {
  WebSocketChannel? channel;


  final StreamController<Map<String, dynamic>> _controller =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get messages => _controller.stream;

  bool get isConnected => channel != null;
  bool _disposed = false;

  void connect(String token) {
    if (_disposed || channel != null) return; // already connected, avoid double-connect

    channel = WebSocketChannel.connect(
      ApiConfig.websocketUri,
    );

    channel!.stream.listen(
      (raw) {
        try {
          final decoded = jsonDecode(raw.toString());
          if (decoded is Map<String, dynamic>) _controller.add(decoded);
        } catch (_) {
          // Ignore malformed or unexpected frames without logging payload details.
        }
      },
      onDone: () {
        debugPrint("Disconnected");
        channel = null;
      },
      onError: (_) {
        channel = null;
        if (!_controller.isClosed) _controller.add({"type": "connection_error"});
      },
    );

    // Authenticate immediately after connecting.
    authenticate(token);
  }

  void authenticate(String token) {
    send({
      "type": WsTypes.auth,
      "token": token,
    });
  }

  void send(Map<String, dynamic> data) {
    channel?.sink.add(jsonEncode(data));
  }

  void disconnect() {
    final active = channel;
    channel = null;
    active?.sink.close();
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    disconnect();
    await _controller.close();
  }
}
