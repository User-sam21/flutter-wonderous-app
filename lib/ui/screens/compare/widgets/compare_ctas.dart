import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';

class CompareCtas extends StatelessWidget {
  const CompareCtas({super.key, required this.leftWonder, required this.rightWonder, required this.onOpen});
  final WonderData leftWonder;
  final WonderData rightWonder;
  final ValueChanged<WonderData> onOpen;

  @override
  Widget build(BuildContext context) {
    Widget btn(WonderData d) => Expanded(
          child: Material(
            color: d.type.bgColor,
            borderRadius: BorderRadius.circular(28),
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: () => onOpen(d),
              child: SizedBox(
                height: 56,
                child: Center(
                  child: Text(
                    'Explore ${d.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: compareText(CompareFonts.raleway, 14, Colors.white, w: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        );
    return Row(children: [btn(leftWonder), const SizedBox(width: 12), btn(rightWonder)]);
  }
}