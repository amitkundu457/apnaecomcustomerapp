// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../Model/ProductModel/OrderModel.dart';
//
// class OrderProvider with ChangeNotifier {
//
//   Future<bool> placeOrder(PostOrderModel order) async {
//     const url = 'https://ecom.equi.co.in/api/purchases';
//
//     try {
//       // Retrieve accessToken from SharedPreferences
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? accessToken = prefs.getString('access_token');
//
//       // Check if token exists
//       if (accessToken == null || JwtDecoder.isExpired(accessToken)) {
//         print('Access token not found or expired');
//         return false;
//       }
//
//       final response = await http.post(
//         Uri.parse(url),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer $accessToken', // Use the retrieved token
//         },
//         body: jsonEncode(order.toJson()),
//       );
//
//       // Print the entire response for debugging
//       print('Response status: ${response.statusCode}');
//       print('Response body: ${response.body}');
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print('Order placed successfully!');
//         return true;
//       } else {
//         print('Failed to place order: ${response.statusCode}, Body: ${response.body}');
//         return false;
//       }
//
//     } catch (error) {
//       print('Error: $error');
//       return false;
//     }
//   }
//
//   // Future<List<Order>> fetchOrders() async {
//   //   final response = await http.get(Uri.parse('https://ecom.equi.co.in/api/purchases'));
//   //
//   //   if (response.statusCode == 200) {
//   //     final List purchases = json.decode(response.body)['purchases'];
//   //     return purchases.map((json) => Order.fromJson(json)).toList();
//   //   } else {
//   //     throw Exception('Failed to load orders');
//   //   }
//   // }
// // Future<List<Order>> fetchOrders() async {
//   //   // Retrieve the access token from SharedPreferences
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   String? token = prefs.getString('access_token');
//   //
//   //   // Check if token is present and decode it to get the customerId
//   //   if (token != null) {
//   //     Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
//   //     if (decodedToken.containsKey('sub')) {
//   //       int? customerId = int.tryParse(decodedToken['sub']);
//   //       print("Customer ID from token: $customerId");
//   //
//   //       if (customerId != null) {
//   //         // Fetch the orders for the specific customer
//   //         final response = await http.get(
//   //             Uri.parse('https://ecom.equi.co.in/api/purchases?customer_id=$customerId')
//   //         );
//   //
//   //         if (response.statusCode == 200) {
//   //           final List purchases = json.decode(response.body)['purchases'];
//   //
//   //           // Filter the orders by the customerId in case the API doesn't handle it
//   //           List<Order> customerOrders = purchases
//   //               .map((json) => Order.fromJson(json))
//   //               .where((order) => order.customerId == customerId.toString()) // Ensure matching customerId
//   //               .toList();
//   //
//   //           return customerOrders;
//   //         } else {
//   //           throw Exception('Failed to load orders');
//   //         }
//   //       }
//   //     }
//   //   }
//   //   throw Exception('Failed to get customer ID');
//   // }
//   Future<List<Order>> fetchOrders() async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? token = prefs.getString('access_token');
//
//       if (token != null) {
//         Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
//         if (decodedToken.containsKey('sub')) {
//           int? customerId = int.tryParse(decodedToken['sub']);
//
//           // Token se Customer ID decode hua
//           print("Customer ID from token: $customerId");
//
//           if (customerId != null) {
//             final response = await http.get(
//                 Uri.parse('https://ecom.equi.co.in/api/purchases?customer_id=$customerId'),
//                 headers: {
//                   'Authorization': 'Bearer $token',
//                   'Content-Type': 'application/json',
//                 }
//             );
//
//             print('Response status: ${response.statusCode}');
//             print('Response body: ${response.body}');
//
//             if (response.statusCode == 200) {
//               final List purchases = json.decode(response.body)['purchases'];
//               print('Parsed Purchases: $purchases');
//
//               // Agar list khali hai, return empty list
//               if (purchases.isEmpty) {
//                 return [];
//               }
//
//               // Sirf wahi orders dikhao jo customer ke liye hain
//               return purchases.map((json) => Order.fromJson(json)).toList();
//             } else {
//               print('Failed to load orders: ${response.body}');
//               throw Exception('Failed to load orders: ${response.body}');
//             }
//           }
//         }
//       }
//       throw Exception('Failed to get customer ID');
//     } catch (error) {
//       print('Error: $error');
//       throw Exception('Failed to fetch orders');
//     }
//   }
//
// }
//
//
// //
// // class OrderProvider with ChangeNotifier {
// //   Future<bool> placeOrder(Order order) async {
// //     const url = 'https://ecom.equi.co.in/api/purchases';
// //     try {
// //       final response = await http.post(
// //         Uri.parse(url),
// //         headers: {'Content-Type': 'application/json'},
// //         body: jsonEncode(order.toJson()),
// //       );
// //
// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         print('Order placed successfully!');
// //         return true;  // Return true on success
// //       } else {
// //         print('Failed to place order: ${response.statusCode}');
// //         return false;  // Return false on failure
// //       }
// //     } catch (error) {
// //       print('Error: $error');
// //       return false;  // Return false on error
// //     }
// //   }
// // }
//
// /// dusra hai ye right code hai   // Future<bool> placeOrder(PostOrderModel order) async {
// //   //   const url = 'https://ecom.equi.co.in/api/purchases';
// //   //   try {
// //   //     final response = await http.post(
// //   //       Uri.parse(url),
// //   //       headers: {'Content-Type': 'application/json'},
// //   //       body: jsonEncode(order.toJson()),
// //   //     );
// //   //
// //   //     if (response.statusCode == 200 || response.statusCode ==201) {
// //   //       print('Order placed successfully!');
// //   //       return true;
// //   //     } else {
// //   //       print('Failed to place order: ${response.statusCode}');
// //   //       return false;
// //   //     }
// //   //   } catch (error) {
// //   //     print('Error: $error');
// //   //     return false;
// //   //   }
// //   // }
//
//

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:com.apnaecom/Controller/Api/Api%20Const.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../../Model/ProductModel/OrderModel.dart';

class OrderProvider with ChangeNotifier {
  Future<bool> placeOrder(PostOrderModel order) async {
    //const url = 'https://ecom.equi.co.in/api/purchases';
    const url = '$BaseUrl$purchasesapi';

    try {
      // Retrieve accessToken from SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      // Check if token exists
      if (accessToken == null || JwtDecoder.isExpired(accessToken)) {
        print('Access token not found or expired');
        return false;
      }

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken', // Use the retrieved token
        },
        body: jsonEncode(order.toJson()),
      );

      // Print the entire response for debugging
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Order placed successfully!');
        return true;
      } else {
        print('Failed to place order: ${response.statusCode}, Body: ${response.body}');
        return false;
      }

    } catch (error) {
      print('Error: $error');
      return false;
    }
  }

  Future<List<Order>> fetchOrders() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      if (token != null) {
        Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
        if (decodedToken.containsKey('sub')) {
          int? customerId = int.tryParse(decodedToken['sub']);

          if (customerId != null) {
            final response = await http.get(
              Uri.parse('$BaseUrl$purchasesapi'),
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
            );

            if (response.statusCode == 200) {
              final List purchases = json.decode(response.body)['purchases'];
              List<Order> filteredOrders = purchases
                  .map((json) => Order.fromJson(json))
                  .where((order) => order.customerId == customerId.toString())
                  .toList();

              return filteredOrders;
            } else {
              throw Exception('Failed to load orders: ${response.body}');
            }
          }
        }
      }
      throw Exception('Failed to get customer ID from token');
    } catch (error) {
      throw Exception('Failed to fetch orders: $error');
    }
  }
  // Future<List<Order>> fetchOrders() async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? token = prefs.getString('access_token');
  //
  //     if (token != null) {
  //       Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
  //       if (decodedToken.containsKey('sub')) {
  //         int? customerId = int.tryParse(decodedToken['sub']);
  //
  //         // Token se Customer ID decode hua
  //         print("Customer ID from token: $customerId");
  //
  //         if (customerId != null) {
  //           final response = await http.get(
  //               Uri.parse('https://ecom.equi.co.in/api/purchases'),
  //               headers: {
  //                 'Authorization': 'Bearer $token',
  //                 'Content-Type': 'application/json',
  //               }
  //           );
  //
  //           print('Response status: ${response.statusCode}');
  //           print('Response body: ${response.body}');
  //
  //           if (response.statusCode == 200) {
  //             final List purchases = json.decode(response.body)['purchases'];
  //             print('Parsed Purchases: $purchases');
  //
  //             // Filter only those orders that belong to the logged-in customer
  //             List<Order> filteredOrders = purchases
  //                 .map((json) => Order.fromJson(json))
  //                 .where((order) => order.customerId == customerId.toString())
  //                 .toList();
  //
  //             if (filteredOrders.isEmpty) {
  //               return [];  // No orders for this customer
  //             }
  //
  //             return filteredOrders;
  //           } else {
  //             print('Failed to load orders: ${response.body}');
  //             throw Exception('Failed to load orders: ${response.body}');
  //           }
  //         }
  //       }
  //     }
  //     throw Exception('Failed to get customer ID');
  //   } catch (error) {
  //     print('Error: $error');
  //     throw Exception('Failed to fetch orders');
  //   }
  // }
}
