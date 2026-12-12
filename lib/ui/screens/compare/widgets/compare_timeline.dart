import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';

import 'package:wonders/ui/screens/compare/compare_utils.dart';
import 'package:wonders/ui/screens/compare/painters/compare_timeline_painter.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_section_label.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';

class CompareTimeline extends StatelessWidget {
  const CompareTimeline({super.key, required this.leftWonder, required this.rightWonder});
  final WonderData leftWonder;
  final WonderData rightWonder;

  @override
  Widget build(BuildContext context) {
    final gap = (leftWonder.startYr - rightWonder.startYr).abs();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompareSectionLabel('01 — TIMELINE'),
        const SizedBox(height: 16),
        Text.rich(
          TextSpan(
            style: compareText(CompareFonts.tenor, 26, CompareColors.ink, h: 1.15),
            children: [
              const TextSpan(text: 'Started '),
              TextSpan(text: '${fmtInt(gap)} years', style: compareText(CompareFonts.tenor, 26, CompareColors.accent, h: 1.15)),
              const TextSpan(text: ' apart'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 150,
          width: double.infinity,
          child: CustomPaint(painter: CompareTimelinePainter(leftWonder, rightWonder)),
        ),
      ],
    );
  }
}