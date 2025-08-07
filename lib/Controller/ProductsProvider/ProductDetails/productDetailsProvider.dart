import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Model/ProductModel/ProductDetailsModel.dart';
import '../../Api/Api Const.dart';

class ProductDetailsProvider with ChangeNotifier {
  ProductDetailsModel? _product;
  bool _isLoading = false;

  ProductDetailsModel? get product => _product;

  bool get isLoading => _isLoading;

  Future<void> fetchProductDetail(int productId) async {
    _isLoading = true;
    notifyListeners();

    final url = '$BaseUrl$productApi/$productId';

    try {
      // Get token from SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('ProductId is right id $productId');
      print(response.body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final product = ProductDetailsModel.fromJson(data);
        _product = product;
        print(product.title);
      } else {
        print('Failed to load product details: ${response.statusCode}');
      }
    } catch (e) {
      print("Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }
}

// class ProductDetailsProvider extends ChangeNotifier {
//   ProductDetailsModel? _product;
//   bool _loading = false;
//
//   ProductDetailsModel? get product => _product;
//   bool get loading => _loading;
//
//   Future<void> fetchProductById(int productId) async {
//     _loading = true;
//     notifyListeners();
//
//     final url = 'https://ecom.equi.co.in/api/products/$productId';
//
//     try {
//       final response = await http.get(Uri.parse(url));
//       print("API Response: ${response.body}");
//
//       if (response.statusCode == 200) {
//         final jsonData = json.decode(response.body);
//
//         // Direct use jsonData, not jsonData['data']
//         if (jsonData != null) {
//           _product = ProductDetailsModel.fromJson(jsonData);
//         } else {
//           print("Data is null inside response.");
//           _product = null;
//         }
//       } else {
//         print("API error with status code: ${response.statusCode}");
//         _product = null;
//       }
//     } catch (e) {
//       print("Error fetching product: $e");
//       _product = null;
//     }
//
//     _loading = false;
//     notifyListeners();
//   }
//
// }
