import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_section_label.dart';

class CompareQuotes extends StatefulWidget {
  const CompareQuotes({super.key, required this.leftWonder, required this.rightWonder});
  final WonderData leftWonder;
  final WonderData rightWonder;

  @override
  State<CompareQuotes> createState() => _CompareQuotesState();
}

class _CompareQuotesState extends State<CompareQuotes> {
  final _quotes = PageController(viewportFraction: 0.82);
  int _quotePage = 0;

  @override
  void dispose() {
    _quotes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [widget.leftWonder, widget.rightWonder];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CompareSectionLabel('04 — IN THEIR WORDS'),
        const SizedBox(height: 16),
        // On sort du padding horizontal de 20 px pour que la 2e carte dépasse
        Transform.translate(
          offset: const Offset(-20, 0),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 290,
            child: PageView.builder(
              controller: _quotes,
              padEnds: false,
              itemCount: items.length,
              onPageChanged: (i) => setState(() => _quotePage = i),
              itemBuilder: (_, i) {
                final d = items[i];
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 20 : 0, right: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
                    decoration: BoxDecoration(
                      color: d.type.bgColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('“', style: compareText(CompareFonts.cinzel, 44, d.type.fgColor, h: 0.6)),
                        const SizedBox(height: 16),
                        Expanded(
                          child: Text(
                            d.pullQuote2,
                            maxLines: 7,
                            overflow: TextOverflow.ellipsis,
                            style: compareText(CompareFonts.cinzel, 17, Colors.white, h: 1.45),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(items.length, (i) {
            final active = i == _quotePage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 22 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: active ? CompareColors.ink : CompareColors.greyLine,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}