import 'package:flutter/material.dart';
import 'package:riders_app/consts.dart';

class TopContainerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint p = Paint();
    p.color = kPrimaryColor;

    RRect rRect = RRect.fromRectXY(Rect.fromLTRB(0, -300, size.width, size.height - 40), 50, 50);
    canvas.drawRRect(rRect, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CurvyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50); // Start bottom-left curve
    path.quadraticBezierTo(
      size.width / 2, size.height,
      size.width, size.height - 50,
    ); // Create curve
    path.lineTo(size.width, 0); // Right edge
    path.close(); // Complete path
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}