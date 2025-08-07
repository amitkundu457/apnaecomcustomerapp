import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class EditAddressProvider with ChangeNotifier {
  bool _isLoading = false;
  Map<String, dynamic> _addressData = {};
  bool get isLoading => _isLoading;
  Map<String, dynamic> get addressData => _addressData;

  // ✅ FETCH Address
  Future<void> fetchAddressById(int addressId) async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    final url = Uri.parse('https://apnaecommerce.in/api/address/$addressId'); // Assuming API like /address/1

    try {
      final response = await http.get(url, headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        _addressData = jsonDecode(response.body)['data'];
      } else {
        throw Exception('Failed to load address');
      }
    } catch (e) {
      print('Fetch error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  // ✅ UPDATE Address
  Future<String?> updateAddress({
    required int addressId,
    required String contactNumber,
    required String houseBuilding,
    required String roadAreaColony,
    required String pincode,
    required String city,
    required String state,
    required String nearbyPlace,
    required String latitude,
    required String longitude,
  }) async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    final url = Uri.parse('https://apnaecommerce.in/api/address');

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'address_id': addressId.toString(),
          'contact_number': contactNumber,
          'house_building': houseBuilding,
          'road_area_colony': roadAreaColony,
          'pincode': pincode,
          'city': city,
          'state': state,
          'nearby_place': nearbyPlace,
          'latitude': latitude,
          'longitude': longitude,
        },
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        return null;
      } else {
        return jsonDecode(response.body)['message'] ?? 'Update failed';
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return 'Error: $e';
    }
  }
}
