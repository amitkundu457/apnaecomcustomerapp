// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// import '../Api/Api Const.dart';
//
// class RegisterProvider with ChangeNotifier {
//   Future<bool> registerUser({
//     required String name,
//     required String email,
//     required String password,
//     required String contactNumbers,
//     required String houseBuilding,
//     required String roadAreaColony,
//     required String pincode,
//     required String city,
//     required String state,
//     required String nearbyPlace,
//     required double latitude,
//     required double longitude,
//   }) async {
//     // final url = Uri.parse('https://ecom.equi.co.in/api/register');
//      final url = Uri.parse('$BaseUrl$register');
//    // final url = Uri.parse('https://apnaecommerce.in/api/register');
//     try {
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           "name": name,
//           "email": email,
//           "password": password,
//           "password_confirmation": password,
//           "contact_number": contactNumbers,
//           "house_building": houseBuilding,
//           "road_area_colony": roadAreaColony,
//           "pincode": pincode,
//           "city": city,
//           "state": state,
//           "nearby_place": nearbyPlace,
//           "latitude": latitude,
//           "longitude": longitude,
//         }),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return true;
//       } else {
//         return false;
//       }
//     } catch (e) {
//       print("Error: $e");
//       return false;
//     }
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../Api/Api Const.dart';

class RegisterProvider with ChangeNotifier {
  // Future<bool> registerUser({
  //   required String name,
  //   required String email,
  //   required String password,
  //   required String contactNumbers,
  //   required String houseBuilding,
  //   required String roadAreaColony,
  //   required String pincode,
  //   required String city,
  //   required String state,
  //   required String nearbyPlace,
  //   required double latitude,
  //   required double longitude,
  // }) async {
  //   final url = Uri.parse("$BaseUrl$register");
  //
  //   final response = await http.post(
  //     url,
  //     body: {
  //       "name": name,
  //       "email": email,
  //       "password": password,
  //       "phone": contactNumbers,
  //       "contact_number": contactNumbers,
  //       "house_building": houseBuilding,
  //       "road_area_colony": roadAreaColony,
  //       "pincode": pincode,
  //       "city": city,
  //       "state": state,
  //       "nearby_place": nearbyPlace,
  //       "latitude": latitude.toString(),
  //       "longitude": longitude.toString(),
  //     },
  //   );
  //
  //   // Accept both 200 and 201 status codes
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     final data = jsonDecode(response.body);
  //
  //     if (data['status'] == true) {
  //       return true; // ✅ Now it will navigate!
  //     }
  //     else {
  //       // Handle message from API if registration fails
  //       final errorMsg = data['message'] ??
  //           'Registration failed due to unknown error.';
  //       throw Exception(errorMsg);
  //     }
  //   } else if (response.statusCode == 422) {
  //     // Conflict – usually means duplicate email or already exists
  //     throw Exception('Your account is already registered.');
  //   } else {
  //     // Handle other unexpected responses
  //     throw Exception('Something went wrong. Please try again later. (${response
  //         .statusCode})');
  //   }
  // }

Future<bool> registerUser({
    required String name,
    required String email,
    required String password,
    required String contactNumbers,
    // required String houseBuilding,
    // required String roadAreaColony,
    required String pincode,
    required String city,
    required String state,
    // required String nearbyPlace,
    required double latitude,
    required double longitude,
  }) async {
    final url = Uri.parse('$BaseUrl$register');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "password_confirmation": password,
          "contact_number": contactNumbers,
          // "house_building": houseBuilding,
          // "road_area_colony": roadAreaColony,
          "pincode": pincode,
          "city": city,
          "state": state,
          // "nearby_place": nearbyPlace,
          "latitude": latitude,
          "longitude": longitude,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        // Extract token (adjust based on actual API response structure)
        final token = data['access_token'] ?? data['token'];

        if (token != null) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', token);
          print("Token saved: $token");
          return true;
        } else {
          print("No token found in response.");
          return false;
        }
      }
      // else if (response.statusCode == 422) {
      //   // Conflict – usually means duplicate email or already exists
      //   throw Exception('Your account is already registered.');
      // }
      else {
        //print("Server error: ${response.statusCode}");
        //print("Response body: ${response.body}");
        throw Exception('${response.body}');
        return false;
      }
    } catch (e) {
      print("Exception during registration: $e");
      return false;
    }
  }
}
