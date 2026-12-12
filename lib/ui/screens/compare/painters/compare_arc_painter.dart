import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';

class CompareArcPainter extends CustomPainter {
  CompareArcPainter({required this.leftColor, required this.rightColor});
  final Color leftColor;
  final Color rightColor;

  @override
  void paint(Canvas canvas, Size s) {
    final a = Offset(s.width * .13, 112);
    final b = Offset(s.width * .87, 112);
    final ctrl = Offset(s.width / 2, -10);
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..quadraticBezierTo(ctrl.dx, ctrl.dy, b.dx, b.dy);
    drawDashedPath(
      canvas,
      path,
      Paint()
        ..color = CompareColors.accentLight
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
      4,
      6,
    );
    // milieu de la courbe (t = .5)
    final mid = Offset(
      .25 * a.dx + .5 * ctrl.dx + .25 * b.dx,
      .25 * a.dy + .5 * ctrl.dy + .25 * b.dy,
    );
    canvas.drawCircle(mid, 4, Paint()..color = CompareColors.accentLight);

    void dot(Offset o, Color c) {
      canvas.drawCircle(o, 16, Paint()..color = c.withValues(alpha: .4));
      canvas.drawCircle(o, 6, Paint()..color = c);
    }

    dot(a, leftColor);
    dot(b, rightColor);
  }

  @override
  bool shouldRepaint(CompareArcPainter old) => old.leftColor != leftColor || old.rightColor != rightColor;
}