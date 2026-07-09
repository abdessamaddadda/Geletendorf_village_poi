class POI {
  final String id;
  final String name;
  final String category;
  final String subcategory;
  final String address;
  final String phone;
  final String website;
  final String openingHours;
  final double latitude;
  final double longitude;

  const POI({
    required this.id,
    required this.name,
    required this.category,
    required this.subcategory,
    required this.address,
    required this.phone,
    required this.website,
    required this.openingHours,
    required this.latitude,
    required this.longitude,
  });

  factory POI.fromJson(Map<String, dynamic> json) {
    final coordinates = json["coordinates"] as Map<String, dynamic>? ?? {};

    return POI(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "Unknown",
      category: json["category"]?.toString() ?? "",
      subcategory: json["subcategory"]?.toString() ?? "",
      address: json["address"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      website: json["website"]?.toString() ?? "",
      openingHours: json["opening_hours"]?.toString() ?? "",
      latitude: (coordinates["latitude"] ?? 0).toDouble(),
      longitude: (coordinates["longitude"] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "category": category,
      "subcategory": subcategory,
      "address": address,
      "phone": phone,
      "website": website,
      "opening_hours": openingHours,
      "coordinates": {"latitude": latitude, "longitude": longitude},
    };
  }
}
