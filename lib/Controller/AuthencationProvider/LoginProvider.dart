import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../Api/Api Const.dart';

class LoginProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _accessToken;

  bool get isLoading => _isLoading;
  String? get accessToken => _accessToken;

  Future<bool> loginUser(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // String url = 'https://ecom.equi.co.in/api/login';
     String url = '$BaseUrl$login';
    //String url = 'https://apnaecommerce.in/api/login';

    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        _accessToken = data["access_token"];

        // Save access token in SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', _accessToken!);

        notifyListeners();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout function to clear access token
  Future<bool> logout() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      _accessToken = null;
      notifyListeners();
      return true; // Indicate success
    } catch (e) {
      return false; // Indicate failure if there's an exception
    }
  }
}
