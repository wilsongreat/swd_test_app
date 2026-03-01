import 'package:flutter/foundation.dart';

class AuthController extends ChangeNotifier {
  bool _obscureText = true;
  bool get obscureText => _obscureText;

  void togglePasswordVisibility() {
    _obscureText = !_obscureText;
    notifyListeners();
  }
}