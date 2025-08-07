import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../Api/Api Const.dart';

class ReturnProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> submitReturn({
    required int productId,
    required int reasonId,
    required String comments,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      if (token == null) {
        print("⚠️ Token missing");
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // final url = Uri.parse('https://ecom.equi.co.in/api/returnitem/${50}'); // ✅ NO TRAILING SLASH
      final url = Uri.parse('$BaseUrl$returnitem/${50}'); // ✅ NO TRAILING SLASH

      final body = {
        "product_id": productId,
        "type": "return",
        "reason_id": reasonId,
        "comments": comments,
        "refund_method": "Bank",
        "bank_details": {
          "account_number": accountNumber,
          "ifsc_code": ifscCode,
          "account_holder_name": accountHolderName,
        }
      };

      print("➡️ API URL: $url");
      print("➡️ Token: $token");
      print("➡️ Body: ${jsonEncode(body)}");

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(body),
      );

      print("✅ Response code: ${response.statusCode}");
      print("✅ Response body: ${response.body}");

      _isLoading = false;
      notifyListeners();

      return response.statusCode == 200;
    } catch (e) {
      print("❌ Exception: $e");
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
