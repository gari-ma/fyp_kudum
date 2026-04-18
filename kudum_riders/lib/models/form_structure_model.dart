import 'package:flutter/cupertino.dart';

class FormStructureModel {
  final int id;
  final String fieldName;
  final String fieldType;
  final int categoryId;
  final String description;
  final int position;
  final List<dynamic> options;

  FormStructureModel({
    required this.id,
    required this.fieldName,
    required this.fieldType,
    required this.categoryId,
    required this.description,
    required this.position,
    required this.options,
  });

  factory FormStructureModel.fromJson(Map<String, dynamic> json) {
    return FormStructureModel(
      id: json['id'],
      fieldName: json['fieldName'],
      fieldType: json['fieldType'],
      categoryId: json['categoryId'] ?? 0,
      description: json['description'],
      position: json['position'],
      options: json['options'] != null ? List<dynamic>.from(json['options']) : [],
    );
  }
}

class FormStructureModelWithTextEditingController extends FormStructureModel {
  TextEditingController textEditingController = TextEditingController();

  FormStructureModelWithTextEditingController({
    required super.id,
    required super.fieldName,
    required super.fieldType,
    required super.categoryId,
    required super.description,
    required super.position,
    required super.options,
  });

  String getValue() {
    return textEditingController.text;
  }
}
