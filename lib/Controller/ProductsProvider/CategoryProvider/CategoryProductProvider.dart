import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:com.apnaecom/Controller/Api/Api%20Const.dart';
import '../../../Model/ProductModel/ProductModel.dart';

class CategoryProductProvider with ChangeNotifier {
  //Shuw pdoduct api
  Product2? product;
  bool isLoading = true;

  //pdoduct api
  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  Future<void> fetchProducts(int subCategoryId) async {
    //final url = Uri.parse('https://ecom.equi.co.in/api/product-subcate/$subCategoryId');
    final url = Uri.parse('$BaseUrl$productcategory/$subCategoryId');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);

      // 🔥 Use the correct key from API response
      final List<dynamic> productData = responseData['categories'];

      _products = productData.map((item) => ProductModel.fromJson(item)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load products');
    }
  }

  // Future<void> fetchProducts(int subCategoryId) async {
  //   final url = Uri.parse('https://ecom.equi.co.in/api/product-subcate/$subCategoryId');
  //   final response = await http.get(url);
  //   print('Fetching products for SubCategoryId: $subCategoryId');
  //   print('Response Data: ${response.body}');
  //   if (response.statusCode == 200) {
  //     final Map<String, dynamic> responseData = json.decode(response.body);
  //     final List<dynamic> productData = responseData['products'];
  //     _products = productData.map((item) => ProductModel.fromJson(item)).toList();
  //     notifyListeners();
  //   } else {
  //     throw Exception('Failed to load products');
  //   }
  // }

}
