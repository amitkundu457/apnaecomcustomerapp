// lib/Provider/address_provider.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class InsertAddressProvider with ChangeNotifier {
  bool _isLoading = false;
  String _message = '';

  bool get isLoading => _isLoading;
  String get message => _message;

  Future<bool> submitAddress(Map<String, String> addressData) async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) {
      _message = "Token not found!";
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final url = Uri.parse('https://apnaecommerce.in/api/address');

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: addressData,
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        _message = "Address added successfully!";
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _message = responseBody['message'] ?? 'Something went wrong';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _message = 'Error: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
