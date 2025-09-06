import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  String? _username;
  String? _email;
  bool _isLoggedIn = false;

  String? get username => _username;
  String? get email => _email;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> login(String username, String email) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _username = username;
    _email = email;
    _isLoggedIn = true;
    
    // Save to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setBool('isLoggedIn', true);
    
    notifyListeners();
  }

  Future<void> register(String username, String email) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _username = username;
    _email = email;
    _isLoggedIn = true;
    
    // Save to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setBool('isLoggedIn', true);
    
    notifyListeners();
  }

  Future<void> logout() async {
    _username = null;
    _email = null;
    _isLoggedIn = false;
    
    // Clear local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('email');
    await prefs.remove('isLoggedIn');
    
    notifyListeners();
  }

  Future<void> checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final username = prefs.getString('username');
    final email = prefs.getString('email');
    
    if (isLoggedIn && username != null && email != null) {
      _username = username;
      _email = email;
      _isLoggedIn = true;
      notifyListeners();
    }
  }
}
