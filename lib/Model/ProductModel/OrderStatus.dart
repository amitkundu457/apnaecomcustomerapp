//OrderTrackingModel.dart
// class OrderTrackingResponse {
//   final bool success;
//   final String message;
//   final List<OrderTrackingData> data;
//
//   OrderTrackingResponse({
//     required this.success,
//     required this.message,
//     required this.data,
//   });
//
//   factory OrderTrackingResponse.fromJson(Map<String, dynamic> json) {
//     return OrderTrackingResponse(
//       success: json['success'],
//       message: json['message'],
//       data: (json['data'] as List)
//           .map((orderTracking) => OrderTrackingData.fromJson(orderTracking))
//           .toList(),
//     );
//   }
// }
class Tracking {
  final String status;
  final String currentLocation;
  final String estimatedDelivery;

  Tracking({  required this.status, required this.currentLocation, required this.estimatedDelivery});

  factory Tracking.fromJson(Map<String, dynamic> json) {
    return Tracking(
      status: json['status'],
      currentLocation: json['current_location'],
      estimatedDelivery: json['estimated_delivery'],
    );
  }
}


class OrderTrackingData {
  final int id;
  final String purchaseId;
  final String status;
  final String? estimatedDelivery;
  final String? currentLocation;
  final String trackingNumber;
  final String? description;
  final String createdAt;
  final String updatedAt;

  OrderTrackingData({
    required this.id,
    required this.purchaseId,
    required this.status,
    this.estimatedDelivery,
    this.currentLocation,
    required this.trackingNumber,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderTrackingData.fromJson(Map<String, dynamic> json) {
    return OrderTrackingData(
      id: json['id'],
      purchaseId: json['purchase_id'],
      status: json['status'],
      estimatedDelivery: json['estimated_delivery'],
      currentLocation: json['current_location'],
      trackingNumber: json['tracking_number'],
      description: json['description'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
