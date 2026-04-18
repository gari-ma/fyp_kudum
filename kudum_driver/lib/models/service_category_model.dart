class ServiceCategoryModel {
  String name;
  String icon;

  ServiceCategoryModel({
    required this.name,
    required this.icon,
  });

  factory ServiceCategoryModel.fromJson(Map<String, dynamic> json) {
    return ServiceCategoryModel(
      name: json['title'],
      icon: json['icon'],
    );
  }
}
