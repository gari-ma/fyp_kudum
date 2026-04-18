import 'package:flutter/material.dart';
import 'package:riders_app/consts.dart';

// Enum for button types
enum ButtonType { primary, secondary, tertiary }

class KudumButton extends StatelessWidget {
  final String text;
  final ButtonType type;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool needsPadding;

  const KudumButton({
    super.key,
    required this.text,
    required this.type,
    required this.onPressed,
    this.isLoading = false,
    this.needsPadding = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: needsPadding
          ? const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8.0,
            )
          : null,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(_getBackgroundColor(type)),
          foregroundColor: WidgetStateProperty.all(_getTextColor(type)),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
              side: BorderSide(color: _getBorderColor(type)),
            ),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 5,
          ),
          width: double.maxFinite,
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                  color: Colors.white,
                ))
              : Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }

  Color _getBackgroundColor(ButtonType type) {
    switch (type) {
      case ButtonType.primary:
        return kPrimaryColor;
      case ButtonType.secondary:
        return Colors.white;
      case ButtonType.tertiary:
        return Colors.transparent;
      default:
        return kPrimaryColor;
    }
  }

  Color _getTextColor(ButtonType type) {
    switch (type) {
      case ButtonType.primary:
        return Colors.white;
      case ButtonType.secondary:
        return kPrimaryColor;
      case ButtonType.tertiary:
        return kPrimaryColor;
      default:
        return Colors.white;
    }
  }

  Color _getBorderColor(ButtonType type) {
    switch (type) {
      case ButtonType.primary:
        return kPrimaryColor;
      case ButtonType.secondary:
        return kPrimaryColor;
      case ButtonType.tertiary:
        return kPrimaryColor;
      default:
        return kPrimaryColor;
    }
  }
}
