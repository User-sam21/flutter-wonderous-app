import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';

class CompareSectionLabel extends StatelessWidget {
  const CompareSectionLabel(this.text, {super.key, this.color = CompareColors.grey});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(text, style: compareText(CompareFonts.mono, 11, color, ls: 2));
}