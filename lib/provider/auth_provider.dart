import 'package:dummy/services/authservice.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? user;

  bool isLoading = false;

  Future<void> login() async {
    isLoading = true;
    notifyListeners();

    try {
      user = await _authService.signInWithGoogle();
    } catch (e) {
      debugPrint('Google login failed: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    user = null;
    notifyListeners();
  }

  bool get isLoggedIn => user != null;
}
