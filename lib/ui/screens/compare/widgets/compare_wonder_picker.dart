import 'package:flutter/material.dart';
import 'package:wonders/common_libs.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_wonder_picker_tile.dart';

class CompareWonderPicker extends StatefulWidget {
  const CompareWonderPicker({
    required this.sideLabel,
    required this.fixed,
    required this.initial,
    required this.fixedIsLeft,
  });
  final String sideLabel;
  final WonderData fixed; // merveille de l'autre côté (verrouillée)
  final WonderData initial;
  final bool fixedIsLeft;

  @override
  State<CompareWonderPicker> createState() => _CompareWonderPickerState();
}

class _CompareWonderPickerState extends State<CompareWonderPicker> {
  late WonderData _picked = widget.initial;

  @override
  Widget build(BuildContext context) {
    final all = wondersLogic.all;
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 28 + MediaQuery.of(context).padding.bottom),
      decoration: const BoxDecoration(
        color: CompareColors.cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(color: CompareColors.sand, borderRadius: BorderRadius.circular(3)),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.sideLabel, style: compareText(CompareFonts.mono, 11, CompareColors.grey, ls: 2)),
                    const SizedBox(height: 6),
                    Text('Compare ${widget.fixed.title} with…', style: compareText(CompareFonts.tenor, 24, CompareColors.ink, h: 1.2)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Semantics(
                button: true,
                label: 'Close',
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: CompareColors.sand)),
                    child: const Icon(Icons.close, size: 18, color: CompareColors.ink),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: all.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 96,
            ),
            itemBuilder: (_, i) {
              final d = all[i];
              return CompareWonderPickerTile(
                data: d,
                selected: d.type == _picked.type,
                locked: d.type == widget.fixed.type,
                lockedLabel: widget.fixedIsLeft ? 'LEFT' : 'RIGHT',
                onTap: () => setState(() => _picked = d),
              );
            },
          ),
          const SizedBox(height: 18),
          Material(
            color: CompareColors.ink,
            borderRadius: BorderRadius.circular(28),
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: () => Navigator.of(context).pop(_picked),
              child: SizedBox(
                height: 56,
                child: Center(
                  child: Text(
                    'Compare with ${_picked.title}',
                    style: compareText(CompareFonts.raleway, 15, CompareColors.cream, w: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}