import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_section_label.dart';

class CompareDidYouKnow extends StatelessWidget {
  const CompareDidYouKnow({super.key, required this.leftWonder, required this.rightWonder});
  final WonderData leftWonder;
  final WonderData rightWonder;

  @override
  Widget build(BuildContext context) {
    Widget row(WonderData d) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: d.type.bgColor, shape: BoxShape.circle),
              child: Text(d.title.characters.first.toUpperCase(), style: compareText(CompareFonts.yeseva, 22, Colors.white)),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(d.callout1, style: compareText(CompareFonts.raleway, 15, CompareColors.body, h: 1.55))),
          ],
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CompareSectionLabel('05 — DID YOU KNOW'),
        const SizedBox(height: 18),
        row(leftWonder),
        const SizedBox(height: 18),
        Container(height: 1, margin: const EdgeInsets.only(left: 64), color: CompareColors.sand),
        const SizedBox(height: 18),
        row(rightWonder),
      ],
    );
  }
}