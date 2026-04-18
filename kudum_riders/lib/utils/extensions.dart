import 'package:flutter/material.dart';

extension MediaQueryExtension on BuildContext {
  double get width => MediaQuery.of(this).size.width;

  double get height => MediaQuery.of(this).size.height;

  void showSnackBar(String content) {
    if (content.contains("Error") || content.contains("Rejected")) {
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(content),
        backgroundColor: Colors.red,
      ));
    } else {
      ScaffoldMessenger.of(this).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(content),
        backgroundColor: Colors.green,
      ));
    }
  }
}
