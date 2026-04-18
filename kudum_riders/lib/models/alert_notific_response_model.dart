class AlertNotificationResponseModel {
  final int id;
  final List<String> formResponse;
  final DateTime submittedAt;
  final DateTime updatedAt;
  final Category category;

  AlertNotificationResponseModel({
    required this.id,
    required this.formResponse,
    required this.submittedAt,
    required this.updatedAt,
    required this.category,
  });

  // Factory method to parse JSON into a model object
  factory AlertNotificationResponseModel.fromJson(Map<String, dynamic> json) {
    return AlertNotificationResponseModel(
      id: json['id'] as int,
      formResponse: List<String>.from(json['formResponse']),
      submittedAt: DateTime.parse(json['submittedAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      category: Category.fromJson(json['category']),
    );
  }

  // Method to convert the model object back into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'formResponse': formResponse,
      'submittedAt': submittedAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'category': category.toJson(),
    };
  }
}

class Category {
  final int id;
  final String title;
  final String icon;
  final int position;

  Category({
    required this.id,
    required this.title,
    required this.icon,
    required this.position,
  });

  // Factory method to parse JSON into a Category object
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int,
      title: json['title'] as String,
      icon: json['icon'] as String,
      position: json['position'] as int,
    );
  }

  // Method to convert the Category object back into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon,
      'position': position,
    };
  }
}
