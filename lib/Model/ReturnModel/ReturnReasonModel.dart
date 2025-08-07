class ReturnReasonModel {
  final int id;
  final String title;
  final String description;

  ReturnReasonModel({required this.id, required this.title, required this.description});

  factory ReturnReasonModel.fromJson(Map<String, dynamic> json) {
    return ReturnReasonModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
    );
  }
}
