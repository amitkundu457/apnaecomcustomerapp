import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// AuthProvider to manage user registration status
class SplaceProvider extends ChangeNotifier {
  bool _isRegistered = false;

  bool get isRegistered => _isRegistered;

  // Check if the user is registered using SharedPreferences
  Future<void> checkIfRegistered() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _isRegistered = prefs.getBool('isRegistered') ?? false;
    notifyListeners();
  }

  // Simulate user registration
  Future<void> registerUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isRegistered', true);
    _isRegistered = true;
    notifyListeners();
  }

  // Clear registration (for testing purposes)
  Future<void> clearRegistration() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('isRegistered');
    _isRegistered = false;
    notifyListeners();
  }
}
