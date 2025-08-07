

import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';

class ProductDetailsModel {
  final int id;
  final String title;
  final String amount;
  final String mrp;
  final String featureImage;
  final String description;
  final String specifications;
  final String categoryName;
  final String unitName;
  final int variantId;
  final List<String> galleries;
  final bool deliveryAvailable; // <- from root
  final String message; // <- from root

  ProductDetailsModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.mrp,
    required this.featureImage,
    required this.description,
    required this.specifications,
    required this.categoryName,
    required this.unitName,
    required this.variantId,
    required this.galleries,
    required this.deliveryAvailable,
    required this.message,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'] ?? {};
    final category = product['category'] ?? {};
    final unit = product['unit'] ?? {};
    final galleryList = product['galleries'] as List<dynamic>? ?? [];

    return ProductDetailsModel(
      id: product['id'] ?? 0,
      title: product['title'] ?? '',
      amount: product['amount'] ?? '',
      mrp: product['mrp'] ?? '',
      featureImage: product['feature_image'] ?? '',
      description: product['description'] ?? '',
      specifications: product['specifications'] ?? '',
      categoryName: category['name'] ?? '',
      unitName: unit['name'] ?? '',
      variantId: product['variant_id'] ?? 0,
      galleries: List<String>.from(galleryList.map((item) => item['image_path'] ?? ''),
      ),
      deliveryAvailable: json['delivery_available'] ?? true,
      message: json['message'] ?? '',
    );
  }


  String get fullImageUrl => ImageBaseUrl + featureImage;

  List<String> get fullGalleryUrls {
    List<String> gallery = galleries.map((path) => ImageBaseUrl + path).toList();
    // Optionally include feature image first:
    gallery.insert(0, fullImageUrl);
    return gallery;
  }
}



// import 'package:com.apnaecom/View/Apps_Logo/ImageUrl.dart';
//
// class ProductDetailsModel {
//   final int id;
//   final String title;
//   final String amount;
//   final String mrp;
//   final String featureImage;
//   final String description;
//   final String specifications;
//   final String categoryName;
//   final String unitName;
//   final int variantId;
//   final List<String> galleries;
//
//
//   ProductDetailsModel({
//     required this.id,
//     required this.title,
//     required this.amount,
//     required this.mrp,
//     required this.featureImage,
//     required this.description,
//     required this.specifications,
//     required this.categoryName,
//     required this.unitName,
//     required this.variantId,
//     required this.galleries,
//   });
//
//   factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
//     return ProductDetailsModel(
//       id: json['id'] ?? 0,
//       title: json['title'] ?? '',
//       amount: json['amount'] ?? '',
//       mrp: json['mrp'] ?? '',
//       featureImage: json['feature_image'] ?? '',
//       description: json['description'] ?? '',
//       specifications: json['specifications'] ?? '',
//       categoryName: json['category_name'] ?? 'Unknown',
//       // kyunki null aa rha hai
//       unitName: json['unit_name'] ?? '',
//       variantId: json['variant_id'] ?? 0,
// //     );
// //   }
// //   String get fullImageUrl => ImageBaseUrl + featureImage;
// // }
//       galleries: (json['galleries'] as List<dynamic>)
//           .map((item) => item['image_path'] as String)
//           .toList(),
//     );
//   }
//
//   String get fullImageUrl => ImageBaseUrl + featureImage;
//   List<String> get fullGalleryUrls {
//     List<String> gallery = galleries.map((path) => ImageBaseUrl + path).toList();
//     // Feature image ko sabse pehle insert karo
//     gallery.insert(0, fullImageUrl);
//     return gallery;
//   }
// }