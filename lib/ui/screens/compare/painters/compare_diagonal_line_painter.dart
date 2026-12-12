import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';

class CompareDiagonalLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..color = CompareColors.cream.withValues(alpha: .55)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final p = Path()
      ..moveTo(s.width * .62, 0)
      ..lineTo(s.width * .38, s.height);
    drawDashedPath(canvas, p, paint, 2, 6);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}