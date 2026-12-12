import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';

class CompareDashedCirclePainter extends CustomPainter {
  CompareDashedCirclePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final p = Path()..addOval(Rect.fromLTWH(0, 0, 66, 66));
    drawDashedPath(canvas, p, paint, 4, 3);
  }

  @override
  bool shouldRepaint(CompareDashedCirclePainter old) => old.color != color;
}