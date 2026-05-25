class CategoryListItem {
  final int id;
  final String name;
  final String status;
  final String? createdAt;

  const CategoryListItem({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
  });

  factory CategoryListItem.fromJson(Map<String, dynamic> json){
    return CategoryListItem(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      status: json['status'] as String? ?? '',
      createdAt: json['created_at']?.toString(),
    );
  }

}