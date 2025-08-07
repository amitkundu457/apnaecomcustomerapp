class Address {
  final int id;
  final int userId;
  final String? name;
  final String contactNumber;
  final String houseBuilding;
  final String roadAreaColony;
  final String pincode;
  final String city;
  final String state;

  Address({
    required this.id,
    required this.userId,
    this.name,
    required this.contactNumber,
    required this.houseBuilding,
    required this.roadAreaColony,
    required this.pincode,
    required this.city,
    required this.state,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      contactNumber: json['contact_number'],
      houseBuilding: json['house_building'],
      roadAreaColony: json['road_area_colony'],
      pincode: json['pincode'],
      city: json['city'],
      state: json['state'],
    );
  }
}
