import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? _user;
  bool _isAdmin = false;

  AuthProvider() {
    _auth.authStateChanges().listen((user) {
      _user = user;
      _isAdmin = user?.email?.trim().toLowerCase() == 'admin@restaurant.com';
      notifyListeners();
    });
  }

  // ======================
  // GETTERS
  // ======================

  User? get user => _user;

  String? get currentUserId => _user?.uid;

  bool get isLoggedIn => _user != null;

  bool get isAdmin => _isAdmin;

  // ======================
  // LOGIN
  // ======================

  Future<String?> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _user = credential.user;
      _isAdmin = email.trim().toLowerCase() == 'admin@restaurant.com';

      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed';
    }
  }

  // ======================
  // REGISTER
  // ======================

  Future<String?> register(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      _user = credential.user;
      _isAdmin = false;

      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Registration failed';
    }
  }

  // ======================
  // LOGOUT
  // ======================

  Future<void> logout() async {
    await _auth.signOut();
    _user = null;
    _isAdmin = false;
    notifyListeners();
  }
}
