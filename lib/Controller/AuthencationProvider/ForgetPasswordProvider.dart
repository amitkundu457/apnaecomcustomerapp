 import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ForgotPasswordProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Future<String> forgotPassword(String email) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://apnaecommerce.in/api/forgot-password");

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {"email": email},
      );

      _isLoading = false;
      notifyListeners();

      final data = json.decode(response.body);

      if (response.statusCode == 200 && data["status"] == true) {
        return data["message"] ?? "Password reset link sent successfully.";
      } else {
        // ✅ Show actual error message from server
        return data["message"] ?? "Something went wrong.";
      }

    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return "Server Error: $e"; // 👈 Show actual error for debugging
    }
  }

  // Future<String> forgotPassword(String email) async {
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   final url = Uri.parse("https://apnaecommerce.in/api/forgot-password");
  //
  //   try {
  //     final response = await http.post(
  //       url,
  //       body: {"email": email},
  //     );
  //
  //     _isLoading = false;
  //     notifyListeners();
  //
  //     final data = json.decode(response.body);
  //     if (response.statusCode == 200 && data["status"] == true) {
  //       return data["message"] ?? "Password reset link sent successfully.";
  //     } else {
  //       return data["message"] ?? "Something went wrong.";
  //     }
  //   } catch (e) {
  //     _isLoading = false;
  //     notifyListeners();
  //     return "Failed to connect. Please try again.";
  //   }
  // }
}