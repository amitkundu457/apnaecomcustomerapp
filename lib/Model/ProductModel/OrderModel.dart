// Post order model ok
class PostOrderModel {
  final int customerId;
  final double total;
  final String currency;
  final String status;
  final String paymentStatus;
  final String paymentMethod;
  final String transactionId; // Include transaction ID for non-COD
  final String date;
  final bool cart;
  final List<OrderProduct> products;

  PostOrderModel({
    required this.customerId,
    required this.total,
    required this.currency,
    required this.status,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.transactionId, // Added transaction ID
    required this.date,
    required this.cart,
    required this.products,
  });

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'total': total,
      'currency': currency,
      'status': status,
      'payment_status': paymentStatus,
      'payment_method': paymentMethod,
      'transaction_id': transactionId, // Include transaction ID in the request
      'date': date,
      'cart': cart,
      'products': products.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderProduct {
  final int productDetailsId; // Changed to productDetailsId
  final int quantity;

  OrderProduct({
    required this.productDetailsId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'product_details_id': productDetailsId, // Match API field name
      'quantity': quantity,
    };
  }
}

///Get order model ok
class Order {
  final String id;
  final String purchaseId;
  final String total;
  final String status;
  final String paymentStatus;
  final String paymentMethod;
  final String date;
  final String customerName;
  final String customerId;

  Order({
    required this.id,
    required this.purchaseId,
    required this.total,
    required this.status,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.date,
    required this.customerName,
    required this.customerId,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      purchaseId: json['purchase_id'].toString(),
      total: json['total'].toString(),
      status: json['status'],
      paymentStatus: json['payment_status'],
      paymentMethod: json['payment_method'],
      date: json['date'],
      customerName: json['customer']['name'],
      customerId: json['customer']['id'].toString(),
    );
  }
}
