class Category {
  final String category;
  final int count;

  const Category({
    required this.category,
    required this.count,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      category: json["category"] ?? "",
      count: json["count"] ?? 0,
    );
  }
}