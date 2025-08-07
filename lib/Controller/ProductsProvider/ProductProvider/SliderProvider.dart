import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../Model/ProductModel/ProductModel.dart';
import '../../Api/Api Const.dart';

class SliderProvider with ChangeNotifier {
  List<SliderModel> _sliders = [];

  List<SliderModel> get sliders => _sliders;

  Future<void> fetchSliders() async {
    //final url = Uri.parse('https://ecom.equi.co.in/api/slider');
    final url = Uri.parse('$BaseUrl$slider');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> sliderData = json.decode(response.body);
      _sliders = sliderData.map((item) => SliderModel.fromJson(item)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load sliders');
    }
  }
}
