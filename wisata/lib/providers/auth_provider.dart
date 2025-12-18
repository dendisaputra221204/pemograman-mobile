import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = "";
  String _userEmail = "";

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  // Fungsi Login
  void login(String email, String password) {
    // Simulasi login sederhana (bisa diganti dengan API nanti)
    if (email.isNotEmpty && password.length >= 6) {
      _isLoggedIn = true;
      _userName = "Muhammad Dendi Saputra";
      _userEmail = email;
      notifyListeners(); // Memberitahu aplikasi untuk pindah ke Dashboard
    }
  }

  // Fungsi Logout
  void logout() {
    _isLoggedIn = false;
    _userName = "";
    _userEmail = "";
    notifyListeners(); // Memberitahu aplikasi untuk kembali ke halaman Login
  }
}