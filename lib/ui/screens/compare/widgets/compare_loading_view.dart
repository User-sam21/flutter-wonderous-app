import 'package:flutter/material.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/painters/compare_diagonal_clipper.dart';

class CompareLoadingView extends StatelessWidget {
  const CompareLoadingView({super.key, this.showSameWonderBanner = false, required this.onChange});
  final bool showSameWonderBanner;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final skel = const Color(0xFFE3D6CE);
    final skel2 = const Color(0xFFEFE2DA);
    Widget bar(double w, double h, Color c, [double r = 6]) => Container(
          width: w,
          height: h,
          decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(r)),
        );
    return Stack(
      children: [
        Column(
          children: [
            SizedBox(
              height: 420,
              child: LayoutBuilder(builder: (context, c) {
                final w = c.maxWidth;
                return Stack(
                  children: [
                    Positioned.fill(child: Container(color: const Color(0xFF272625))),
                    Positioned.fill(
                      child: ClipPath(
                        clipper: CompareDiagonalClipper(left: true),
                        child: Container(color: const Color(0xFF3A3734)),
                      ),
                    ),
                    Positioned(top: 52, left: 20, child: _circle(44, const Color(0xFF514F4D))),
                    Positioned(top: 52, right: 20, child: _circle(44, const Color(0xFF514F4D))),
                    Positioned(top: 122, left: 22, child: bar(90, 18, const Color(0xFF514F4D), 4)),
                    Positioned(top: 152, left: 22, child: bar(150, 30, const Color(0xFF514F4D))),
                    Positioned(bottom: 70, right: 22, child: bar(120, 30, const Color(0xFF514F4D))),
                    Positioned(
                      left: w / 2 - 40,
                      top: 170,
                      child: Opacity(opacity: .25, child: _circle(80, CompareColors.cream)),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 36,
                        decoration: const BoxDecoration(
                          color: CompareColors.cream,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bar(110, 12, skel, 4),
                  const SizedBox(height: 14),
                  bar(250, 26, skel),
                  const SizedBox(height: 14),
                  Container(
                    height: 110,
                    decoration: BoxDecoration(color: skel2, borderRadius: BorderRadius.circular(16)),
                  ),
                  const SizedBox(height: 14),
                  bar(140, 12, skel, 4),
                  const SizedBox(height: 14),
                  Container(
                    height: 60,
                    decoration: BoxDecoration(color: skel2, borderRadius: BorderRadius.circular(16)),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showSameWonderBanner)
          Positioned(
            left: 16,
            right: 16,
            bottom: 28,
            child: SafeArea(
              top: false,
              child: Semantics(
                liveRegion: true,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
                  decoration: BoxDecoration(
                    color: CompareColors.ink,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .3),
                        blurRadius: 30,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: CompareColors.accentLight, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Pick two different wonders to compare.',
                          style: compareText(CompareFonts.raleway, 14, CompareColors.cream, h: 1.4),
                        ),
                      ),
                      TextButton(
                        onPressed: () => onChange(),
                        style: TextButton.styleFrom(
                          minimumSize: const Size(44, 44),
                          foregroundColor: CompareColors.accentLight,
                        ),
                        child: Text('CHANGE', style: compareText(CompareFonts.raleway, 13, CompareColors.accentLight, ls: 1, w: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

    Widget _circle(double d, Color c) =>
      Container(width: d, height: d, decoration: BoxDecoration(color: c, shape: BoxShape.circle));
}