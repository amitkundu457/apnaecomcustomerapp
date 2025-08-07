import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../Api/Api Const.dart';

class FavoriteProvider with ChangeNotifier {
  Map<int, bool> _favorites = {}; // Stores the favorite status for products

  Map<int, bool> get favorites => _favorites;

  bool isFavorite(int productId) {
    return _favorites[productId] ?? false;
  }

  Future<bool> toggleFavorite(int productId) async {
    try {
      // Fetch token and customer_id from SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');
      String? customerId = prefs.getString('access_token'); // Corrected customer_id

      if (accessToken == null || customerId == null) {
        print('Error: Access token or customer_id not found');
        return false; // Indicate failure
      }
      // API URL for favorite
      // final url = 'https://ecom.equi.co.in/api/wishlist/add';
      final url = '$BaseUrl$wishlist';

      // Perform the request
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({
          'customer_id': customerId,
          'product_details_id': productId, // Use product_details_id as in Postman
        }),
      ).timeout(Duration(seconds: 10));

      // print('Response Status Code: ${response.statusCode}');
      // print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        // Successfully updated favorite, toggle the status
        _favorites[productId] = !_favorites.containsKey(productId)
            ? true
            : !_favorites[productId]!;
        notifyListeners();
        return true;
      } else {
        // Handle API error
        print('Failed to update favorite status');
        print('Error Details: ${response.body}');
        return false;
      }
    } catch (error) {
      print('Error toggling favorite: $error');
      return false;
    }
  }
}


class WishlistProvider with ChangeNotifier {
  List<Map<String, dynamic>> _wishlistProducts = [];

  List<Map<String, dynamic>> get wishlistProducts => _wishlistProducts;

  Future<void> fetchWishlist() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      print("Access token not found!");
      return;
    }

    try {
      final response = await http.get(
        // Uri.parse('https://ecom.equi.co.in/api/wishlist'),
        Uri.parse('$BaseUrl$getwishlist'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final wishlist = data['wishlist'] ?? [];

        List<Map<String, dynamic>> products = [];

        for (var item in wishlist) {
          var product = item['product_detail'];

          // If null, fetch manually (optional and only if API available)
          if (product == null) {
            final productId = item['product_details_id'];
            final detailRes = await http.get(
              // Uri.parse('https://ecom.equi.co.in/api/product-details/$productId'),
              Uri.parse('$BaseUrl$productdetails/$productId'),
              headers: {
                'Authorization': 'Bearer $accessToken',
                'Accept': 'application/json',
              },
            );

            if (detailRes.statusCode == 200) {
              product = json.decode(detailRes.body)['data'];
            }
          }

          // Now if product is still null, skip
          if (product != null) {
            products.add({
              'productName': product['title'] ?? '',
              'price': product['amount'].toString(),
              'mrp': product['mrp'].toString(),
              'imageUrl': product['feature_image'] ,
              'isOutOfStock': (product['total_stock'] ?? 0) <= 0,
            });
          }
        }

        _wishlistProducts = products;
        notifyListeners();
      } else {
        print('Failed to fetch wishlist: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('Exception in fetchWishlist: $e');
    }
  }
}





// class WishlistGetProvider with ChangeNotifier {
//   List<dynamic> _wishlist = [];
//   bool _loading = false;
//
//   List<dynamic> get wishlist => _wishlist;
//   bool get loading => _loading;
//
//   Future<void> fetchWishlist() async {
//     _loading = true;
//     notifyListeners();
//
//     try {
//       // Get customer_id aur access token SharedPreferences se
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? customerId = prefs.getString('access_token');
//       String? accessToken = prefs.getString('access_token');
//
//       if (customerId != null && accessToken != null) {
//         final url = 'https://ecom.equi.co.in/api/wishlist?customer_id=$customerId';
//
//         // API request with access token in headers
//         final response = await http.get(
//           Uri.parse(url),
//           headers: {
//             'Authorization': 'Bearer $accessToken',
//           },
//         );
//
//         if (response.statusCode == 200) {
//           final data = json.decode(response.body);
//
//           // Ensure 'wishlist' key exists and is a list
//           if (data['wishlist'] != null && data['wishlist'] is List) {
//             // Iterate through the wishlist and handle null values
//             _wishlist = data['wishlist'].map((item) {
//               return {
//                 'id': item['id'] ?? 0,
//                 'user_id': item['user_id'] ?? 0,
//                 'product_details_id': item['product_details_id'] ?? 0,
//                 'created_at': item['created_at'] ?? '',
//                 'updated_at': item['updated_at'] ?? '',
//                 'product_detail': {
//                   'id': item['product_detail']['id'] ?? 0,
//                   'type': item['product_detail']['type'] ?? '',
//                   'title': item['product_detail']['title'] ?? '',
//                   'amount': item['product_detail']['amount'] ?? '0.00',
//                   'mrp': item['product_detail']['mrp'] ?? '0.00',
//                   'description': item['product_detail']['description'] ?? 'No description available',
//                   'feature_image': item['product_detail']['feature_image'] ?? 'default_image.jpg',
//                   // Handle specifications and attributes
//                   'specifications': item['product_detail']['specifications'] ?? 'No specifications',
//                   'attributes': item['product_detail']['attributes'] ?? 'No attributes',
//                 }
//               };
//             }).toList();
//           } else {
//             _wishlist = [];
//             print('Wishlist not found');
//           }
//         } else {
//           print('Failed to load wishlist: ${response.statusCode}');
//         }
//       } else {
//         print('Customer ID ya Access Token SharedPreferences me nahi mila');
//       }
//     } catch (error) {
//       print('Error fetching wishlist: $error');
//     }
//
//     _loading = false;
//     notifyListeners();
//   }
// }

//eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2Vjb20uZXF1aS5jby5pbi9hcGkvbG9naW4iLCJpYXQiOjE3NDI5MTAyMjMsImV4cCI6MTc0MjkxMzgyMywibmJmIjoxNzQyOTEwMjIzLCJqdGkiOiJOT0ZTanFuZ0IxSGJrWXQ0Iiwic3ViIjoiMjEiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.uPZoy2GyYcqZ4twLPri5lJ-xCxGSbM-KnfipmjrSWzA