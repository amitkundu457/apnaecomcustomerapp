import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Model/ProductModel/ProductModel.dart';
import '../../Api/Api Const.dart';

class ProductProvider with ChangeNotifier {
  //Shuw pdoduct api
  Product2? product;
  bool isLoading = true;

  //pdoduct api
  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  Future<void> fetchProducts() async {
    //final url = Uri.parse('https://ecom.equi.co.in/api/products');
    final url = Uri.parse('$BaseUrl$productApi');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      // The response contains a 'products' key
      final Map<String, dynamic> responseData = json.decode(response.body);
      final List<dynamic> productData = responseData['products']; // Correct this
      _products = productData.map((item) => ProductModel.fromJson(item)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load products');
    }
  }
}



  // // Fetch product details by product ID
  // Future<void> fetchProductDetails(int productId) async {
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final response = await http.get(Uri.parse('https://ecom.equi.co.in/api/products/$productId'));
  //
  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //     product = ProductDetails.fromJson(data);
  //   } else {
  //     product = null;
  //   }
  //
  //   isLoading = false;
  //   notifyListeners();
  // }
//}
