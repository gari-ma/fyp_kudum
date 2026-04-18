import 'package:flutter/material.dart';
import 'package:kudum_driver/consts.dart';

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
