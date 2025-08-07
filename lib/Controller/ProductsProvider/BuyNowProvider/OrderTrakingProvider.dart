// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class OrderTrackingProvider with ChangeNotifier {
//   String? currentStatus;
//   bool isLoading = false;
//   String? errorMessage;
//
//   Future<void> fetchOrderTrackingData() async {
//     isLoading = true;
//     notifyListeners();  // UI ko batata hai ke data load ho raha hai
//     final url = 'https://ecom.equi.co.in/api/trackordersapi';
//     try {
//       final response = await http.get(Uri.parse(url));
//       if (response.statusCode == 200) {
//         final responseData = json.decode(response.body);
//         currentStatus = responseData['data'][0]['status'];
//         errorMessage = null;  // clear any previous error
//       } else {
//         errorMessage = 'Failed to load data';
//       }
//     } catch (error) {
//       errorMessage = 'Something went wrong!';
//     }
//     isLoading = false;
//     notifyListeners();  // Status update hone ke baad UI ko notify karo
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Api/Api Const.dart';

// TrackingProvider class for managing the tracking data
class TrackingProvider with ChangeNotifier {
  String status = '';
  String currentLocation = '';
  String estimatedDelivery = '';
  bool isLoading = false;
  String? errorMessage;

  // Fetch Tracking Data
  Future<void> fetchTrackingDetails(String purchaseId) async {
    //final url = 'https://ecom.equi.co.in/api/purchases';
    final url = '$BaseUrl$purchasesapi';

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      // Get access token from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final purchases = data['purchases'] as List<dynamic>;

        final matched = purchases.firstWhere(
              (item) => item['purchase_id'] == purchaseId,
          orElse: () => null,
        );

        if (matched != null) {
          status = (matched['delivery_status'] ?? 'unknown').toString().toLowerCase();
          currentLocation = matched['current_location'] ?? 'Unknown Location';
          estimatedDelivery = matched['estimated_delivery'] ?? 'Unknown Date';
        } else {
          errorMessage = 'Purchase not found for ID: $purchaseId';
        }
      } else {
        errorMessage = 'Failed to fetch tracking details. CODE: ${response.statusCode}';
      }
    } catch (error) {
      errorMessage = 'An error occurred: $error';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Example static methods for dates (replace with actual API logic)
  // String getOrderedDate() => '2025-03-06';
  // String getProcessingDate() => '2025-03-07';
  // String getShippedDate() => '2025-03-08';
  // String getOutForDeliveryDate() => '2025-03-09';
  // String getDeliveredDate() => '2025-03-10';
}


//purachage wala provider hai ok
class Purchase00Provider with ChangeNotifier {
  List<Map<String, dynamic>> _purchaseItems = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get purchaseItems => _purchaseItems;
  bool get isLoading => _isLoading;

  Future<void> fetchPurchaseDetails(String purchaseId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // final response = await http.get(Uri.parse('https://ecom.equi.co.in/api/purchases'));
      final response = await http.get(Uri.parse('$BaseUrl$purchasesapi'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print(data); // Print the API response to check the data

        final purchase = data['purchases'].firstWhere(
              (purchase) => purchase['purchase_id'] == purchaseId,
          orElse: () => null,
        );

        if (purchase != null) {
          _purchaseItems = List<Map<String, dynamic>>.from(purchase['purchase_items']);
          print(_purchaseItems); // Print to check if purchase items are fetched
        } else {
          print('No matching purchase found');
        }
      } else {
        throw Exception('Failed to load purchase details');
      }
    } catch (e) {
      print('Error fetching purchase details: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

//traking delivery sttus provider ok
class OrderTrackingAddressProvider with ChangeNotifier {
  Map<String, dynamic> _address = {};

  Map<String, dynamic> get address => _address;

  Future<void> fetchOrdersAddress() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? customerId = prefs.getString('access_token'); // Fetch token from SharedPreferences

    if (customerId != null) {
      try {
        // final response = await http.get(
        //   Uri.parse('https://ecom.equi.co.in/api/addresses?user_id=$customerId'),
        // );
        final response = await http.get(
          Uri.parse('$BaseUrl$purchasesapi?user_id=$customerId'),
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          _address = data['address']; // Assuming 'address// ' is the key
          notifyListeners();
        } else {
          print('Failed to fetch address');
        }
      } catch (e) {
        print('Error fetching address: $e');
      }
    }
  }
}