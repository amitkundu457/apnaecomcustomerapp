import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:com.apnaecom/Controller/Api/Api%20Const.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class MyApiProvider with ChangeNotifier {
  Future<void> placeOrder({
    required String customerId,
    required String paymentMethod,
    required List<Map<String, dynamic>> products,
    required double total,
    required int totalQuantity,
  }) async {
    //final url = Uri.parse('https://ecom.equi.co.in/api/purchases');
    final url = Uri.parse('$BaseUrl$purchasesapi');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('access_token');

    if (token == null || token.isEmpty) {
      print("❌ Token is null or empty");
      return;
    }
    print("🔐 Sending token: $token");

    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      "customer_id": customerId,
      "total": total.toStringAsFixed(2),
      "currency": "INR",
      "status": "Pending",
      "payment_status": "Unpaid",
      "payment_method": paymentMethod,
      "transaction_id": "",
      "date": DateTime.now().toIso8601String(),
      "products": products
    });

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("📦 Response status: ${response.statusCode}");
      print("📦 Response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("✅ Order Placed Successfully");

      } else if (response.statusCode == 401) {
        print("❌ Unauthorized - Token might be invalid or expired.");
      } else {
        print("❌ API error: ${response.statusCode}, ${response.body}");
      }
    } catch (e) {
      print("❌ Exception: $e");
    }
  }
}
