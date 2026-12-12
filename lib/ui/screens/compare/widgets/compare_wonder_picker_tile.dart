import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';

class CompareWonderPickerTile extends StatelessWidget {
  const CompareWonderPickerTile({
    required this.data,
    required this.selected,
    required this.locked,
    required this.lockedLabel,
    required this.onTap,
  });
  final WonderData data;
  final bool selected;
  final bool locked;
  final String lockedLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: locked ? 0.45 : 1,
      child: GestureDetector(
        onTap: locked ? null : onTap,
        child: Semantics(
          button: true,
          enabled: !locked,
          selected: selected,
          label: data.title,
          child: Container(
            decoration: BoxDecoration(
              color: data.type.bgColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: selected ? CompareColors.ink : Colors.transparent, width: 3),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Positioned(
                  right: -26,
                  top: -26,
                  child: Container(
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: data.type.fgColor.withValues(alpha: .55), width: 10),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: compareText(CompareFonts.yeseva, 17, Colors.white, h: 1.15),
                        ),
                        //const SizedBox(height: 4),
                        Text(
                          data.regionTitle.toUpperCase(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: compareText(CompareFonts.mono, 9, Colors.white.withValues(alpha: .8), ls: 1),
                        ),
                      ],
                    ),
                  ),
                ),
                if (selected)
                  Positioned(
                    top: 7,
                    right: 7,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(color: CompareColors.cream, shape: BoxShape.circle),
                      child: const Icon(Icons.check, size: 14, color: CompareColors.ink),
                    ),
                  ),
                if (locked)
                  Positioned(
                    top: 7,
                    right: 7,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: CompareColors.ink.withValues(alpha: .6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(lockedLabel, style: compareText(CompareFonts.mono, 9, Colors.white, ls: 1)),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}