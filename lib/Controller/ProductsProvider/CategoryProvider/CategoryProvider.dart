import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../Api/Api Const.dart';

class Category {
  final int id;
  final String name;
  final String image;

  Category({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      image: json['image'] ?? '',
    );
  }
}

class CategoriesProvider with ChangeNotifier {
  List<Category> _categories = [];
  List<Category> get categories => _categories;

  bool isLoading = false;

  Future<void> fetchCategories() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('$BaseUrl$categoriesapi'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> data = jsonData['categories'] ?? [];
        _categories = data.map((json) => Category.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error fetching categories: $e');
    }

    isLoading = false;
    notifyListeners();
  }
}

class SubCategory {
  final int id;
  final String name;
  final String? image;

  SubCategory({required this.id, required this.name, this.image});

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}

class SubCategoriesProvider with ChangeNotifier {
  List<SubCategory> _subcategories = [];
  List<SubCategory> get subcategories => _subcategories;

  bool isLoading = false;

  Future<void> fetchSubCategories(int categoryId) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('$BaseUrl$subcategoriesapi/$categoryId'),);
      // final response = await http.get(
      //   Uri.parse('https://ecom.equi.co.in/api/sub-categories/$categoryId'),
      // );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> data = jsonData['sub_categories'] ?? [];
        _subcategories = data.map((json) => SubCategory.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error fetching subcategories: $e');
    }
    isLoading = false;
    notifyListeners();
  }
}
