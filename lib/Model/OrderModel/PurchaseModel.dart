class Purchase {
  final int id;
  final String purchaseId;
  final String total;
  final String date;
  final String status;
  final List<PurchaseItem> items;

  Purchase({
    required this.id,
    required this.purchaseId,
    required this.total,
    required this.date,
    required this.status,
    required this.items,
  });

  factory Purchase.fromJson(Map<String, dynamic> json) {
    final List<dynamic> itemsJson = json['purchase_items'] ?? [];
    List<PurchaseItem> itemList =
    itemsJson.map((item) => PurchaseItem.fromJson(item)).toList();

    return Purchase(
      id: json['id'],
      purchaseId: json['purchase_id'] ?? '',
      total: json['total'] ?? '0.00', // ✅ fixed
      date: json['date'] ?? '',
      status: json['status'] ?? '',
      items: itemList,
    );
  }
}

class PurchaseItem {
  final String productName;
  final String productImage;

  PurchaseItem({
    required this.productName,
    required this.productImage,
  });

  factory PurchaseItem.fromJson(Map<String, dynamic> json) {
    final details = json['product_details'] ?? {};
    return PurchaseItem(
      productName: details['title'] ?? 'Unknown',
      productImage: details['feature_image'] ?? '',
    );
  }
}
