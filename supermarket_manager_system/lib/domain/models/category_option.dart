class CategoryOption {
  final int id;
  final String name;

  const CategoryOption({
    required this.id,
    required this.name,
  });

  factory CategoryOption.fromJson(Map<String, dynamic> json){
    return CategoryOption(
      id:(json['id'] as num?)?.toInt()??0,
      name: json['name'] as String ?? '',
    );
  }
}