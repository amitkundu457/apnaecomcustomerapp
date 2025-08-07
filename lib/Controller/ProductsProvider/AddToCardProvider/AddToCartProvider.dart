import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:com.apnaecom/Controller/Api/Api%20Const.dart';
import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Model/CartModel/CartSummary.dart';

class AddToCartProvider with ChangeNotifier {
  Future<void> addToCart(int productId, int quantity, double price, Map<String, dynamic> attributes) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    if (token == null) throw Exception('Not authenticated');

    //final url = Uri.parse('https://ecom.equi.co.in/api/cart');
    final url = Uri.parse('$BaseUrl$cart');

    final bodyData = {
      'product_id': productId,
      'quantity': quantity,
      'price': price,
      'attributes': attributes,
    };

    print("📦 Final Payload: ${jsonEncode(bodyData)}");

    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(bodyData),
    );

    print("📬 Status Code: ${response.statusCode}");
    print("📬 Response Body: ${response.body}");

    if (response.statusCode != 201) {
      throw Exception('API error ${response.statusCode}');
    }
    notifyListeners();
  }
}



class CartProviderGet extends ChangeNotifier {
  List<CartItemModel> _cartItems = [];
  bool _isLoading = false;
  String? _error;

  List<CartItemModel> get cartItems => _cartItems;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final String url = '$BaseUrl$cart';
  final String _imageBaseUrl = '$ImageBaseUrl';

  Future<void> fetchCartItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');
      if (token == null) {
        _error = 'Customer not logged in';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
     print(response.body);
      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded is Map && decoded.containsKey('cart')) {
          final List<dynamic> cartList = decoded['cart'];
          _cartItems = cartList.map((item) => CartItemModel.fromJson(item, _imageBaseUrl)).toList();
        } else {
          _cartItems = [];
          _error = 'Invalid response format';
        }
      } else {
        _error = 'Server error: ${response.statusCode}';
        _cartItems = [];
      }
    } catch (e) {
      _error = 'Failed to load cart: $e';
      _cartItems = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeCartItem(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('access_token');
    if (token == null) return;

    final deleteUrl = '$url/$id';

    try {
      final response = await http.delete(
        Uri.parse(deleteUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        _cartItems.removeWhere((item) => item.id == id);
        notifyListeners();
      }
    } catch (e) {
      print('❌ Exception while removing item: $e');
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}

// class CartProviderGet extends ChangeNotifier {
//   List<Map<String, dynamic>> _cartItems = [];
//   bool _isLoading = false;
//   String? _error;
//
//   List<Map<String, dynamic>> get cartItems => _cartItems;
//   bool get isLoading => _isLoading;
//   String? get error => _error;
//
//   final String url = '$BaseUrl$cart';
//   final String _imageBaseUrl = 'https://apnaecommerce.in/api/storage/';
//
//   Future<void> fetchCartItems() async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? token = prefs.getString('access_token');
//       print('🔐 Token: $token');
//
//       if (token == null) {
//         _error = 'Customer not logged in';
//         _isLoading = false;
//         notifyListeners();
//         return;
//       }
//
//       final response = await http.get(
//         Uri.parse(url),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//         },
//       );
//       print('📦 API Response: ${response.body}');
//
//       if (response.statusCode == 200) {
//         final decoded = json.decode(response.body);
//         if (!(decoded is Map) || !decoded.containsKey('cart')) {
//           _error = 'Invalid response format';
//           _cartItems = [];
//         } else {
//           List<dynamic> cartList = decoded['cart'];
//           print('🛒 Fetched ${cartList.length} items');
//
//           _cartItems = cartList.map<Map<String, dynamic>>((item) {
//             final product = item['product'] ?? {};
//             return {
//               'id': item['id'],
//               'product_id': item['product_id'],
//               'quantity': item['quantity'],
//               'price': product['amount'] ?? '0.00',
//               'mrp': product['mrp'] ?? '',
//               'product_name': product['title']?.trim() ?? '',
//               'product_image': product['feature_image'] != null
//                   ? _imageBaseUrl + product['feature_image']
//                   : '',
//               'product': {
//                 'title': product['title']?.trim() ?? '',
//                 'feature_image': product['feature_image'] ?? '',
//               }
//             };
//           }).toList();
//         }
//       } else {
//         _error = 'Server error: ${response.statusCode}';
//         _cartItems = [];
//       }
//     } catch (e) {
//       _error = 'Failed to load cart: $e';
//       _cartItems = [];
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> removeCartItem(int id) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('access_token');
//     if (token == null) return;
//
//     final deleteUrl = '$url/$id'; // Assuming DELETE /api/cart/{id}
//
//     try {
//       final response = await http.delete(
//         Uri.parse(deleteUrl),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Accept': 'application/json',
//         },
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 204) {
//         _cartItems.removeWhere((item) => item['id'] == id);
//         notifyListeners();
//       } else {
//         print('❌ Failed to remove from server: ${response.body}');
//       }
//     } catch (e) {
//       print('❌ Exception while removing item: $e');
//     }
//   }
//
//   void clearCart() {
//     _cartItems.clear();
//     notifyListeners();
//   }
// }
