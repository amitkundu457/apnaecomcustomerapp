// class CartSummary {
//   final double subtotal;
//   final double discount;
//   final double total;
//   final String appliedCoupon;
//
//   CartSummary({
//     required this.subtotal,
//     required this.discount,
//     required this.total,
//     required this.appliedCoupon,
//   });
//
//   // Factory constructor to create CartSummary from JSON
//   factory CartSummary.fromJson(Map<String, dynamic> json) {
//     return CartSummary(
//       subtotal: json['subtotal']?.toDouble() ?? 0.0,
//       discount: json['discount']?.toDouble() ?? 0.0,
//       total: json['total']?.toDouble() ?? 0.0,
//       appliedCoupon: json['applied_coupon'] ?? 'N/A',
//     );
//   }
// }
class CartItemModel {
  final int id;
  final int productId;
  final int quantity;
  final String price;
  final String mrp;
  final String productName;
  final String productImage;
  final ProductModel product;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.mrp,
    required this.productName,
    required this.productImage,
    required this.product,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json, String imageBaseUrl) {
    final productData = json['product'] ?? {};
    return CartItemModel(
      id: json['id'] ?? 0,
      productId: json['product_id'] ?? 0,
      quantity: json['quantity'] ?? 1,
      price: productData['amount']?.toString() ?? '0.00',
      mrp: productData['mrp']?.toString() ?? '',
      productName: productData['title']?.toString().trim() ?? '',
      productImage: productData['feature_image'] != null
          ? imageBaseUrl + productData['feature_image']
          : '',
      product: ProductModel.fromJson(productData),
    );
  }
}
class ProductModel {
  final String title;
  final String featureImage;

  ProductModel({
    required this.title,
    required this.featureImage,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title']?.toString().trim() ?? '',
      featureImage: json['feature_image']?.toString() ?? '',
    );
  }
}
