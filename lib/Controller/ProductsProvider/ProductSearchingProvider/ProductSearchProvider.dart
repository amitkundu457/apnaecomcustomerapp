import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../Api/Api Const.dart';

class SearchProvider with ChangeNotifier {
  List _searchResults = [];
  bool _isLoading = false;

  List get searchResults => _searchResults;
  bool get isLoading => _isLoading;

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    //final url = Uri.parse('https://ecom.equi.co.in/api/productsearch?search=$query');
    final url = Uri.parse('$BaseUrl$productsearch?search=$query');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _searchResults = data['products'];  // assuming response has a products array
      } else {
        _searchResults = [];
      }
    } catch (error) {
      _searchResults = [];
      print('Error fetching search results: $error');
    }

    _isLoading = false;
    notifyListeners();
  }
}
