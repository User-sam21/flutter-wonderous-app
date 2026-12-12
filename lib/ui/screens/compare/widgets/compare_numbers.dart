import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/compare_utils.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_mirror_row.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_section_label.dart';

class CompareNumbers extends StatelessWidget {
  const CompareNumbers({super.key, required this.leftWonder, required this.rightWonder});
  final WonderData leftWonder;
  final WonderData rightWonder;

  @override
  Widget build(BuildContext context) {
    final lc = leftWonder.type.bgColor;
    final rc = rightWonder.type.bgColor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CompareSectionLabel('02 — BY THE NUMBERS'),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(leftWonder.title.toUpperCase(), style: compareText(CompareFonts.tenor, 13, lc, ls: 1)),
            Text(rightWonder.title.toUpperCase(), style: compareText(CompareFonts.tenor, 13, rc, ls: 1)),
          ],
        ),
        const SizedBox(height: 18),
        CompareMirrorRow(
          label: 'YEARS TO BUILD',
          left: yearsToBuild(leftWonder),
          right: yearsToBuild(rightWonder),
          leftColor: lc,
          rightColor: rc,
        ),
        const SizedBox(height: 18),
        CompareMirrorRow(
          label: 'AGE TODAY',
          left: ageToday(leftWonder),
          right: ageToday(rightWonder),
          leftColor: lc,
          rightColor: rc,
        ),
        const SizedBox(height: 18),
        Text(
          'COMPLETED',
          textAlign: TextAlign.center,
          style: compareText(CompareFonts.raleway, 12, CompareColors.grey, ls: 1.5, w: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(fmtYear(leftWonder.endYr), textAlign: TextAlign.end, style: compareText(CompareFonts.yeseva, 22, lc)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(fmtYear(rightWonder.endYr), style: compareText(CompareFonts.yeseva, 22, rc)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}