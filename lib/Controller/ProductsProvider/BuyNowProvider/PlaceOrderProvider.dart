import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:com.apnaecom/Model/OrderModel/PurchaseModel.dart' show Purchase;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Api/Api Const.dart';

class PurchasesProvider with ChangeNotifier {
  Future<void> placeOrder({
    required String customerId,
    required List<Map<String, dynamic>> products,
    required double totalAmount,
    required String instruction,
    required String paymentMethod, // ✅ New param
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    final url = Uri.parse("$BaseUrl$purchasesapi");

    final response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "customer_id": customerId,
        "total": totalAmount,
        "currency": "INR",
        "status": "Ordered",
        "delivery_status": "pending",
        "payment_status": "Paid",
        "payment_method": paymentMethod, // ✅ dynamic payment method
        "transaction_id": "TXN${DateTime.now().millisecondsSinceEpoch}",
        "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
        "products": products,
        "instruction": instruction,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      debugPrint("Order Placed Successfully ✅");
    } else {
      throw Exception("Failed to place order 🚫");
    }
  }

// Future<void> placeOrder({
  //   required String customerId,
  //   required List<Map<String, dynamic>> products,
  //   required double totalAmount,
  //   required String instruction,
  // }) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final token = prefs.getString('access_token');
  //
  //   //final url = Uri.parse("https://ecom.equi.co.in/api/purchases");
  //   final url = Uri.parse("$BaseUrl$purchasesapi");
  //
  //   final response = await http.post(
  //     url,
  //     headers: {
  //       'Accept': 'application/json',
  //       'Authorization': 'Bearer $token',
  //       'Content-Type': 'application/json',
  //     },
  //     body: jsonEncode({
  //       "customer_id": customerId,
  //       "total": totalAmount, // Make sure it's double, not string
  //       //"quantity":products.quantity,
  //       "currency": "INR",
  //       "status": "Ordered",
  //       "delivery_status": "pending", // add this since your API expects it
  //       "payment_status": "Paid",
  //       "payment_method": "Online",
  //       "transaction_id": "TXN${DateTime.now().millisecondsSinceEpoch}",
  //       "date": DateFormat("yyyy-MM-dd").format(DateTime.now()), // required format
  //       "products": products,
  //       "instruction":instruction,
  //       //"ins_des":instruction
  //
  //     }),
  //   );
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     debugPrint("Order Placed Successfully ✅");
  //   } else {
  //     throw Exception("Failed to place order 🚫");
  //   }
  // }
}


class MyOrderProvider with ChangeNotifier {
  List<Purchase> _purchases = [];

  List<Purchase> get purchases => _purchases;

  Future<void> fetchPurchases() async {
    final prefs = await SharedPreferences.getInstance();
    final customerId = prefs.getString('access_token');
    print("Fetched Token: $customerId");

    //final url = Uri.parse("https://ecom.equi.co.in/api/purchases");
    final url = Uri.parse("$BaseUrl$purchasesapi");

    try {
      final response = await http.get(url, headers: {
        'Authorization': 'Bearer $customerId',
        'Accept': 'application/json',
      });

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> purchaseData = data['purchases'];
        print("Fetched orders count: ${purchaseData.length}");

        _purchases = purchaseData.map((item) => Purchase.fromJson(item)).toList();
        notifyListeners();
      } else {
        print("Server error: ${response.body}");
      }
    } catch (e) {
      print("Error fetching purchases: $e");
    }
  }
}
