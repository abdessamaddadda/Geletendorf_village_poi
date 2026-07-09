class Statistics {
  final int total;

  final Map<String, dynamic> categories;

  const Statistics({
    required this.total,
    required this.categories,
  });

  factory Statistics.fromJson(Map<String, dynamic> json) {
    return Statistics(
      total: json["total"] ?? 0,
      categories:
          Map<String, dynamic>.from(json["categories"] ?? {}),
    );
  }
}