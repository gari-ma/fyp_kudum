class CategoryModel {
  int id;
  String name;
  String icon;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['title'],
      icon: json['icon'],
    );
  }
}
