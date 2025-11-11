import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isAdmin = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _isAdmin;

  void login(String email, String password) {
    // Vérifiez ici les identifiants admin (mock)
    if (email == 'admin@socialnest.com' && password == 'admin123') {
      _isLoggedIn = true;
      _isAdmin = true;
      notifyListeners();
    }
  }

  void register(String email, String password) {
    // Ici, vous pouvez enregistrer l'admin dans Firebase
    _isLoggedIn = true;
    _isAdmin = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _isAdmin = false;
    notifyListeners();
  }
}