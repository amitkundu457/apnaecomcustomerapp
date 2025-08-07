

import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';

class G_ProductModel {
  final int id;
  final String title;
  final String amount;
  final String mrp;
  final String featureImage;
  final String? description; // ✅ Add this line

  // 👇 Extra custom fields
  // String? customNote;
  int? selectedQuantity;

  G_ProductModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.mrp,
    required this.selectedQuantity,
    required this.featureImage,
    this.description,
  });
  factory G_ProductModel.fromJson(Map<String, dynamic> json) {
    return G_ProductModel(
      id: json['id'],
      title: json['title'],
      amount: json['amount'],
      mrp: json['mrp'],
      selectedQuantity: json['selectedQuantity'],
      featureImage: json['feature_image'].toString().replaceFirst(RegExp(r'^/+'), ''),
      description: json['description'],
    );
  }

  String get fullImageUrl => ImageBaseUrl + featureImage;
}