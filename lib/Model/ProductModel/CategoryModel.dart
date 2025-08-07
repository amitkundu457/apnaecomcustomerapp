// class Category {
//   final int id;
//   final String name;
//   final String description;
//   final List<Subcategory> subcategories;
//
//   Category({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.subcategories,
//   });
//
//   factory Category.fromJson(Map<String, dynamic> json) {
//     var subcategoriesFromJson = json['subcategories'] as List;
//     List<Subcategory> subcategoriesList = subcategoriesFromJson
//         .map((subcategoryJson) => Subcategory.fromJson(subcategoryJson))
//         .toList();
//
//     return Category(
//       id: json['id'],
//       name: json['name'],
//       description: json['description'],
//       subcategories: subcategoriesList,
//     );
//   }
// }
//
// class Subcategory {
//   final int id;
//   final String name;
//   final String description;
//   final int categoryId;
//
//   Subcategory({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.categoryId,
//   });
//
//   factory Subcategory.fromJson(Map<String, dynamic> json) {
//     return Subcategory(
//       id: json['id'],
//       name: json['name'],
//       description: json['description'],
//       categoryId: json['category_id'],
//     );
//   }
// }


class Category {
  final int id;
  final String name;
  final String description;
  final List<Subcategory> subcategories;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.subcategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    var subcategoriesFromJson = json['subcategories'] as List;
    List<Subcategory> subcategoriesList = subcategoriesFromJson
        .map((subcategoryJson) => Subcategory.fromJson(subcategoryJson))
        .toList();

    return Category(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      subcategories: subcategoriesList,
    );
  }
}

class Subcategory {
  final int id;
  final String name;
  final String description;
  final int categoryId;
  final String? image;

  Subcategory({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    this.image,
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      categoryId: json['category_id'],
      image: json['image'] != null ? json['image'] : null,
    );
  }
}
