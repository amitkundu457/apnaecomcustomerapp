import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../Api/Api Const.dart';

class PrivacypolicyProvider with ChangeNotifier {
  String? privacypolicy;
  bool isLoading = true;

  Future<void> fetchTermsContent() async {
    try {
      // final response = await http.get(Uri.parse('https://ecom.equi.co.in/api/terms-condition'));
      final response = await http.get(Uri.parse('$BaseUrl$policies'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        privacypolicy = data['privacy_policy'];
      }
    } catch (e) {
      print("Error fetching terms: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchreturnplicy() async {
    try {
      // final response = await http.get(Uri.parse('https://ecom.equi.co.in/api/terms-condition'));
      final response = await http.get(Uri.parse('$BaseUrl$policies'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        privacypolicy = data['return_policy'];
      }
    } catch (e) {
      print("Error fetching terms: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
