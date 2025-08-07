import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../Model/ReturnModel/ReturnReasonModel.dart';
import '../Api/Api Const.dart';

class ReturnReasonProvider with ChangeNotifier {
  List<ReturnReasonModel> _reasons = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<ReturnReasonModel> get reasons => _reasons;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchReturnReasons() async {
    _isLoading = true;
    notifyListeners();

    // final url = Uri.parse("https://ecom.equi.co.in/api/res-category");
    final url = Uri.parse("$BaseUrl$rescategory");

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        _reasons = data.map((e) => ReturnReasonModel.fromJson(e)).toList();
      } else {
        _errorMessage = "Failed to load reasons";
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
