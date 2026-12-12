import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';

class CompareMirrorRow extends StatelessWidget {
  const CompareMirrorRow({
    required this.label,
    required this.left,
    required this.right,
    required this.leftColor,
    required this.rightColor,
  });
  final String label;
  final int left;
  final int right;
  final Color leftColor;
  final Color rightColor;

  @override
  Widget build(BuildContext context) {
    final maxV = math.max(1, math.max(left, right));
    return Column(
      children: [
        Text(label, style: compareText(CompareFonts.raleway, 12, CompareColors.grey, ls: 1.5, w: FontWeight.w700)),
        const SizedBox(height: 8),
        LayoutBuilder(builder: (context, c) {
          final half = (c.maxWidth - 4) / 2;
          final maxBar = math.max(8.0, half - 8 - 66); // 66 px réservés au chiffre
          double bw(int v) => math.max(4.0, v / maxV * maxBar);
          return TweenAnimationBuilder<double>(
            key: ValueKey('$label$left$right'),
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            builder: (_, t, __) => Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(fmtInt(left), style: compareText(CompareFonts.yeseva, 22, leftColor)),
                      const SizedBox(width: 8),
                      Container(
                        width: math.max(4.0, bw(left) * t),
                        height: 12,
                        decoration: BoxDecoration(
                          color: leftColor,
                          borderRadius: const BorderRadius.horizontal(left: Radius.circular(6)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: math.max(4.0, bw(right) * t),
                        height: 12,
                        decoration: BoxDecoration(
                          color: rightColor,
                          borderRadius: const BorderRadius.horizontal(right: Radius.circular(6)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(fmtInt(right), style: compareText(CompareFonts.yeseva, 22, rightColor)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}