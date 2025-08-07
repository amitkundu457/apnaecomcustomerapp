import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart';
import 'package:com.apnaecom/Controller/Api/Api%20Const.dart';
import '../../../Model/ProductModel/BrandModel.dart';

class BrandProvider with ChangeNotifier {
  List<Brand> _brands = [];

  List<Brand> get brands => _brands;

  Future<void> fetchBrands() async {

     //final url = Uri.parse('https://ecom.equi.co.in/api/brands');
     final url = Uri.parse('$BaseUrl$brandsapi');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      _brands = data.map((item) => Brand.fromJson(item)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load brands');
    }
  }
}