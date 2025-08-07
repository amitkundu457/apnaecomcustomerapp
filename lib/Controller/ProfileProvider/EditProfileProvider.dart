import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileProvider extends ChangeNotifier {
  Map<String, dynamic> _profileData = {};
  bool _isLoading = false;
  String? _errorMessage;

  Map<String, dynamic> get profileData => _profileData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse('https://ecom.equi.co.in/api/customers'),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final user = decoded['customers'][0]['user'];
        final address = (user['address'] != null && user['address'].isNotEmpty)
            ? user['address'][0]
            : {};

        _profileData = {
          'name': user['name'] ?? '',
          'email': user['email'] ?? '',
          'contact_number': address['contact_number'] ?? '',
          'house_building': address['house_building'] ?? '',
          'road_area_colony': address['road_area_colony'] ?? '',
          'pincode': address['pincode'] ?? '',
          'city': address['city'] ?? '',
          'state': address['state'] ?? '',
          'nearby_place': address['nearby_place'] ?? '',
          'latitude': address['latitude']?.toString() ?? '',
          'longitude': address['longitude']?.toString() ?? '',
        };
      } else {
        _errorMessage = 'Failed to load profile';
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      final uri = Uri.parse('https://ecom.equi.co.in/api/user-edit');

      var request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';

      request.fields['_method'] = 'PUT';
      data.forEach((key, value) {
        request.fields[key] = value;
      });

      final response = await request.send();

      if (response.statusCode == 200) {
        await fetchProfile(); // update local data
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Profile update error: $e");
      return false;
    }
  }
}




class ProfileUpdateProvider extends ChangeNotifier {
  File? selectedImage;
  String? _accessToken;

  void setSelectedImage(File? image) {
    selectedImage = image;
    notifyListeners();
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString('access_token');
  }

  Future<void> updateProfile({
    required String id,
    required String name,
    required String email,
    required String contactNumber,
    required String house,
    required String road,
    required String pincode,
    required String city,
    required String state,
    required String nearby,
    required String latitude,
    required String longitude,
  }) async {
    await loadToken();
    if (_accessToken == null) throw Exception("Token not found");

    final url = Uri.parse('https://foodport.equi.website/api/customers/$id');
    final request = http.MultipartRequest('POST', url);
    request.headers['Authorization'] = 'Bearer $_accessToken';

    request.fields.addAll({
      'name': name,
      'email': email,
      'contact_number': contactNumber,
      'house_building': house,
      'road_area_colony': road,
      'pincode': pincode,
      'city': city,
      'state': state,
      'nearby_place': nearby,
      'latitude': latitude,
      'longitude': longitude,
    });

    if (selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'image',
        selectedImage!.path,
      ));
    }

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    print("🔵 Response ${response.statusCode}: $responseBody");

    if (response.statusCode != 200) {
      throw Exception('Profile update failed');
    }
  }
}
