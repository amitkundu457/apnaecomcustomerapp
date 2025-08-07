class ProductModel {
  final int id;
  final String? title; // Nullable
  final String? amount; // Nullable
  final String? mrp; // Nullable
  final String slug;
  final String? featureImage; // Nullable
  final String? categoryId; // Nullable
  final String? subCategoryId; // Nullable
  final String? brandId; // Nullable
  final String? shortDescription; // Nullable
  final String? description; // Nullable
  final String? totalStock; // Nullable
  final String? taxId; // Nullable
  final String? sku; // Nullable
  final String? galleryId; // Nullable
  final int? specificationStatus; // Nullable
  final String createdAt;
  final String updatedAt;
  final int? subSubCategoryId; // Nullable
  final String coin; // Required

  ProductModel({
    required this.id,
    this.title,
    this.amount,
    this.mrp,
    required this.slug,
    this.featureImage,
    this.categoryId,
    this.subCategoryId,
    this.brandId,
    this.shortDescription,
    this.description,
    this.totalStock,
    this.taxId,
    this.sku,
    this.galleryId,
    this.specificationStatus,
    required this.createdAt,
    required this.updatedAt,
    this.subSubCategoryId,
    required this.coin,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title']?.toString(),
      amount: json['amount']?.toString(),
      mrp: json['mrp']?.toString(),
      slug: json['slug']?.toString() ?? '',
      featureImage: json['feature_image']?.toString(),
      categoryId: json['category_id']?.toString(),
      subCategoryId: json['sub_category_id']?.toString(),
      brandId: json['brand_id']?.toString(),
      shortDescription: json['short_description']?.toString(),
      description: json['description']?.toString(),
      totalStock: json['total_stock']?.toString(),
      taxId: json['tax_id']?.toString(),
      sku: json['sku']?.toString(),
      galleryId: json['gallery_id']?.toString(),
      specificationStatus: json['specification_status'] as int?,
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      subSubCategoryId: json['sub_sub_category_id'] as int?,
      coin: json['coin']?.toString() ?? '', // Parse coin correctly
    );
  }
}

// Home page silder Image in Home Page
class SliderModel {
  final int id;
  final String title;
  final String image;

  SliderModel({required this.id, required this.title, required this.image});

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
    );
  }
}

//product details model
class Product2 {
  final int id;
  final String title;
  final String amount;
  final String mrp;
  final String slug;
  final String featureImage;
  final int categoryId;
  final String subCategoryId;
  final String brandId;
  final String shortDescription;
  final String description;
  final int totalStock;
  final String taxId;
  final String sku;
  final String galleryId;
  final int specificationStatus;
  final String createdAt;
  final String updatedAt;
  final int subSubCategoryId;
  final String? categoryName;
  final String? subCategoryName;
  final int? variantId;
  final String? variantName;
  final String? variantPrice;

  Product2({
    required this.id,
    required this.title,
    required this.amount,
    required this.mrp,
    required this.slug,
    required this.featureImage,
    required this.categoryId,
    required this.subCategoryId,
    required this.brandId,
    required this.shortDescription,
    required this.description,
    required this.totalStock,
    required this.taxId,
    required this.sku,
    required this.galleryId,
    required this.specificationStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.subSubCategoryId,
    this.categoryName,
    this.subCategoryName,
    this.variantId,
    this.variantName,
    this.variantPrice,
  });

  // Factory method to create an instance from JSON
  factory Product2.fromJson(Map<String, dynamic> json) {
    return Product2(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown',
      amount: json['amount']?.toString() ?? '0.00',
      mrp: json['mrp']?.toString() ?? '0.00',
      slug: json['slug'] ?? '',
      featureImage: json['feature_image'] ?? '',
      categoryId: json['category_id'] ?? 0,
      subCategoryId: json['sub_category_id']?.toString() ?? '',
      brandId: json['brand_id']?.toString() ?? '',
      shortDescription: json['short_description'] ?? '',
      description: json['description'] ?? '',
      totalStock: json['total_stock'] ?? 0,
      taxId: json['tax_id']?.toString() ?? '',
      sku: json['sku'] ?? '',
      galleryId: json['gallery_id']?.toString() ?? '',
      specificationStatus: json['specification_status'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      subSubCategoryId: json['sub_sub_category_id'] ?? 0,
      categoryName: json['category_name'],
      subCategoryName: json['sub_category_name'],
      variantId: json['variant_id'],
      variantName: json['variant_name'],
      variantPrice: json['variant_price']?.toString(),
    );
  }
}