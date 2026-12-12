import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';
import 'package:wonders/ui/screens/compare/painters/compare_arc_painter.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_section_label.dart';

class CompareDistance extends StatelessWidget {
  const CompareDistance({super.key, required this.leftWonder, required this.rightWonder});
  final WonderData leftWonder;
  final WonderData rightWonder;

  @override
  Widget build(BuildContext context) {
    final km = haversineKm(leftWonder.lat, leftWonder.lng, rightWonder.lat, rightWonder.lng).round();
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(color: CompareColors.ink, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CompareSectionLabel('03 — DISTANCE', color: CompareColors.sand),
          const SizedBox(height: 6),
          SizedBox(
            height: 150,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: CompareArcPainter(
                      leftColor: leftWonder.type.fgColor,
                      rightColor: rightWonder.type.fgColor,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 64,
                  child: Text.rich(
                    TextSpan(
                      style: compareText(CompareFonts.tenor, 40, CompareColors.cream, h: 1),
                      children: [
                        TextSpan(text: fmtInt(km)),
                        TextSpan(text: ' km', style: compareText(CompareFonts.tenor, 16, CompareColors.sand)),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${fmtLat(leftWonder.lat)} · ${fmtLng(leftWonder.lng)}', style: compareText(CompareFonts.mono, 10, CompareColors.sand)),
              Text('${fmtLat(rightWonder.lat)} · ${fmtLng(rightWonder.lng)}', style: compareText(CompareFonts.mono, 10, CompareColors.sand)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'As the crow flies, from ${leftWonder.regionTitle.split(',').first.trim()} '
            'to ${rightWonder.regionTitle.split(',').first.trim()}.',
            style: compareText(CompareFonts.raleway, 14, CompareColors.cream, h: 1.5),
          ),
        ],
      ),
    );
  }
}