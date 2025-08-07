import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Api/Api Const.dart';

class ReviewProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> submitRating(int productId, int rating, String review) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? customerId = prefs.getInt('access_token'); // Get customer ID

    if (customerId == null) {
      throw Exception('Customer ID not found');
    }

    _isLoading = true;
    notifyListeners();

    // var url = Uri.parse('https://ecom.equi.co.in/api/customer-ratings');
    var url = Uri.parse('$BaseUrl$customerratings');
    var body = jsonEncode({
      'access_token': customerId.toString(),
      'rating': rating.toString(),
      'review': review.toString(),
      'product_id': productId.toString(),
    });

    try {
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);
        print('Response message: ${responseData['message']}');
        return responseData['message'];
      } else {
        var errorData = jsonDecode(response.body);
        print('Failed to submit review: ${errorData['message']}');
        throw Exception('Failed to submit review: ${errorData['message']}');
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Error caught: $e');
      throw Exception('Failed to submit review: $e');
    }
  }
}
