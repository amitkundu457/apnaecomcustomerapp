import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Model/CustomerAddressModel/AddressModel.dart';

class AddressProvider with ChangeNotifier {
  List<Address> _addresses = [];
  List<Address> get addresses => _addresses;

  Future<List<Address>> fetchAddresses() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) {
      print('⚠️ Token not found');
      return [];
    }

    final url = Uri.parse('https://apnaecommerce.in/api/address');

    final response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      _addresses = jsonList.map((e) => Address.fromJson(e)).toList();
      notifyListeners();
      return _addresses;
    } else {
      print('❌ Failed to load address: ${response.statusCode}');
      print('Response Body: ${response.body}');
      return [];
    }
  }
}
