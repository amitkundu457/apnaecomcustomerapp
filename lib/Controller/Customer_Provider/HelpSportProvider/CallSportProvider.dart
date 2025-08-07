import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../Api/Api Const.dart';

class CallSupportProvider with ChangeNotifier {
  String _callSupportNumber = '';
  bool _isLoading = false;

  String get callSupportNumber => _callSupportNumber;
  bool get isLoading => _isLoading;

  Future<void> fetchCallSupportNumber() async {
    _isLoading = true;
    notifyListeners();

    try {
      //final response = await http.get(Uri.parse('https://foodport.equi.website/api/call-supports'));
      final response = await http.get(Uri.parse('$BaseUrl$callsupport'));

      // print("API Status Code: ${response.statusCode}");
      // print("API Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data is List && data.isNotEmpty && data[0]['phone_number'] != null) {
          _callSupportNumber = data[0]['phone_number'].toString().trim();
        } else {
          _callSupportNumber = '';
        }
      } else {
        _callSupportNumber = '';
      }
    } catch (e) {
      print("Fetch Error: $e");
      _callSupportNumber = '';
    }

    _isLoading = false;
    notifyListeners();
  }
}
