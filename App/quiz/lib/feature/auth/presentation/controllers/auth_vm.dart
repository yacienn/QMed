import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import 'package:quiz/feature/auth/domain/entities/auth_result.dart';
import 'package:quiz/feature/auth/domain/repositories/token_store.dart';
import 'package:quiz/feature/auth/domain/usecases/sign_in.dart';
import 'package:quiz/feature/auth/domain/usecases/sign_up.dart';

class AuthVm extends ChangeNotifier {
  AuthVm({required SignInUseCase signIn, required SignUpUseCase signUp, required TokenStore tokenStore})
      : _signIn = signIn, _signUp = signUp, _tokenStore = tokenStore { checkToken(); }

  final SignInUseCase _signIn;
  final SignUpUseCase _signUp;
  final TokenStore _tokenStore;
  String? token;
  String? userName;
  bool? isLoggedIn;
  String? signUpError;

  Future<bool> login(String name, String password) async {
    final result = await _signIn(name, password);
    final session = result.session;
    if (!result.isSuccess || session == null) {
      signUpError = result.message ?? 'Could not sign in. Try again.';
      notifyListeners();
      return false;
    }
    try {
      await _tokenStore.save(session.token);
    } catch (_) {
      signUpError = 'Could not save your session securely. Try again.';
      notifyListeners();
      return false;
    }
    token = session.token;
    userName = session.userName;
    isLoggedIn = true;
    signUpError = null;
    notifyListeners();
    return true;
  }

  Future<bool> signUp(String name, String password) async {
    final result = await _signUp(name, password);
    signUpError = result.message;
    notifyListeners();
    return result.isSuccess;
  }

  void clearSignUpError() { signUpError = null; notifyListeners(); }

  Future<void> logOut() async {
    try { await _tokenStore.clear(); } catch (_) {}
    token = null;
    isLoggedIn = false;
    userName = null;
    signUpError = null;
    notifyListeners();
  }

  Future<void> checkToken() async {
    try {
      final storedToken = await _tokenStore.read();
      if (storedToken != null && (storedToken.isEmpty || JwtDecoder.isExpired(storedToken))) {
        await _tokenStore.clear();
        token = null;
        userName = null;
        isLoggedIn = false;
      } else {
        token = storedToken;
        isLoggedIn = storedToken != null;
      }
    } catch (_) {
      token = null;
      userName = null;
      isLoggedIn = false;
      try { await _tokenStore.clear(); } catch (_) {}
    }
    notifyListeners();
  }
}
