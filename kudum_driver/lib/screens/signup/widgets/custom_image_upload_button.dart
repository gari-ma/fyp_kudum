import 'package:flutter/material.dart';
import 'package:kudum_driver/widgets/buttons.dart';

class ImageUploadButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final String? imageUrl;

  const ImageUploadButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8.0,
      ),
      child: Column(
        children: [
          imageUrl != null
              ? Image.network(
                  imageUrl!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[200],
                  child: Center(
                    child: Text(
                      "No image uploaded",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 10),
          KudumButton(
            text: text,
            type: ButtonType.secondary,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}
