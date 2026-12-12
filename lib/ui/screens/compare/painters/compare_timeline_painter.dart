import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';

class CompareTimelinePainter extends CustomPainter {
  CompareTimelinePainter(this.a, this.b);
  final WonderData a;
  final WonderData b;

  @override
  void paint(Canvas canvas, Size s) {
    // Échelle dynamique
    final minY = math.min(a.startYr, b.startYr);
    final maxY = math.max(a.endYr, b.endYr);
    var lo = (minY / 250).floor() * 250;
    var hi = (maxY / 250).ceil() * 250;
    if (hi <= lo) hi = lo + 250;
    final step = math.max(250, (((hi - lo) / 4) / 250).ceil() * 250);
    hi = lo + step * ((hi - lo) / step).ceil();
    double x(int y) => (y - lo) / (hi - lo) * s.width;

    // Axe + graduations
    const axisY = 112.0;
    final axis = Paint()
      ..color = CompareColors.greyLine
      ..strokeWidth = 1;
    canvas.drawLine(const Offset(0, axisY), Offset(s.width, axisY), axis);
    for (int y = lo; y <= hi; y += step) {
      final isZero = y == 0;
      final px = x(y).clamp(0.5, s.width - 0.5).toDouble();
      canvas.drawLine(
        Offset(px, isZero ? axisY - 12 : axisY - 6),
        Offset(px, isZero ? axisY + 12 : axisY + 6),
        Paint()
          ..color = isZero ? CompareColors.ink : CompareColors.greyLine
          ..strokeWidth = 1,
      );
      final label = y == 0 ? '0' : fmtYear(y);
      final st = compareText(CompareFonts.mono, 10, isZero ? CompareColors.ink : CompareColors.grey);
      final tp = TextPainter(text: TextSpan(text: label, style: st), textDirection: TextDirection.ltr)..layout();
      final dx = (px - tp.width / 2).clamp(0.0, s.width - tp.width).toDouble();
      tp.paint(canvas, Offset(dx, axisY + 16));
    }

    // Voies : la plus ancienne en haut
    final first = a.startYr <= b.startYr ? a : b;
    final second = identical(first, a) ? b : a;

    void bar(WonderData d, double top, {required bool labelAbove}) {
      final x1 = x(d.startYr);
      final x2 = math.max(x(d.endYr), x1 + 8);
      final color = d.type.bgColor;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTRB(x1, top, x2, top + 14), const Radius.circular(7)),
        Paint()..color = color,
      );
      final label = '${d.title.toUpperCase()} · ${fmtYear(d.startYr)} → ${fmtYear(d.endYr)}';
      final tp = TextPainter(
        text: TextSpan(text: label, style: compareText(CompareFonts.mono, 11, color)),
        textDirection: TextDirection.ltr,
      )..layout();
      if (labelAbove) {
        final dx = math.min(x1, s.width - tp.width);
        tp.paint(canvas, Offset(math.max(0.0, dx), top - 24));
      } else {
        final right = x2 + 8;
        final dx = right + tp.width <= s.width ? right : math.max(0.0, s.width - tp.width);
        final dy = right + tp.width <= s.width ? top : top + 18;
        tp.paint(canvas, Offset(dx, dy));
      }
    }

    bar(first, 58, labelAbove: true);
    bar(second, 82, labelAbove: false);

    // Crochet pointillé entre les deux débuts
    final x1 = x(first.startYr);
    final x2 = x(second.startYr);
    if ((x2 - x1).abs() > 2) {
      const r = 8.0;
      final path = Path()..moveTo(x1, 28);
      if (x2 - x1 > 2 * r) {
        path
          ..lineTo(x1, 6 + r)
          ..quadraticBezierTo(x1, 6, x1 + r, 6)
          ..lineTo(x2 - r, 6)
          ..quadraticBezierTo(x2, 6, x2, 6 + r)
          ..lineTo(x2, 28);
      } else {
        path
          ..lineTo(x1, 6)
          ..lineTo(x2, 6)
          ..lineTo(x2, 28);
      }
      drawDashedPath(
        canvas,
        path,
        Paint()
          ..color = CompareColors.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
        4,
        3,
      );
    }
  }

  @override
  bool shouldRepaint(CompareTimelinePainter old) => old.a != a || old.b != b;
}