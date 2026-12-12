import 'package:flutter/material.dart';
import 'package:wonders/assets.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/styles/wonders_color_extensions.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/painters/compare_dashed_circle_painter.dart';
import 'package:wonders/ui/screens/compare/painters/compare_diagonal_clipper.dart';
import 'package:wonders/ui/screens/compare/painters/compare_diagonal_line_painter.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_outline_chip.dart';

class CompareHero extends StatefulWidget {
  const CompareHero({super.key, required this.leftWonder, required this.rightWonder, required this.onBack, required this.onSwap, required this.onChange});
  final WonderData leftWonder;
  final WonderData rightWonder;
  final VoidCallback onBack;
  final VoidCallback onSwap;
  /// true = côté gauche, false = côté droit
  final ValueChanged<bool> onChange;

  @override
  State<CompareHero> createState() => _CompareHeroState();
}

class _CompareHeroState extends State<CompareHero> {
  static const _swapDuration = Duration(milliseconds: 450);

  /// Incrémenté à chaque échange : fait tourner l'icône d'un demi-tour.
  int _swapTurns = 0;

  void _handleSwap() {
    setState(() => _swapTurns++);
    widget.onSwap();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 540,
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth;
        const h = 540.0;
        return Stack(
          children: [
            Positioned.fill(child: Container(color: CompareColors.ink)),
            Positioned.fill(child: _heroHalf(widget.leftWonder, left: true)),
            Positioned.fill(child: _heroHalf(widget.rightWonder, left: false)),
            Positioned.fill(
              child: CustomPaint(painter: CompareDiagonalLinePainter()),
            ),

            // Barre du haut
            Positioned(
              top: 0,
              left: 20,
              right: 20,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _roundBtn(Icons.chevron_left, 'Back', widget.onBack),
                      Text('COMPARE', style: compareText(CompareFonts.tenor, 14, CompareColors.cream, ls: 4)),
                      _roundBtn(Icons.swap_horiz, 'Swap wonders', _handleSwap, turns: _swapTurns / 2),
                    ],
                  ),
                ),
              ),
            ),

            // Gauche
            Positioned(
              top: 122,
              left: 22,
              width: 190,
              child: _heroLabel(widget.leftWonder, alignEnd: false),
            ),
            // Droite
            Positioned(
              bottom: 64,
              right: 22,
              width: 190,
              child: _heroLabel(widget.rightWonder, alignEnd: true),
            ),

            // Médaillon VS
            Positioned(
              left: w / 2 - 40,
              top: h / 2 - 40 - 18,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: CompareColors.cream,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .35),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: CustomPaint(
                    painter: CompareDashedCirclePainter(color: CompareColors.accent),
                    child: SizedBox(
                      width: 66,
                      height: 66,
                      child: Center(child: Text('vs', style: compareText(CompareFonts.cinzel, 22, CompareColors.ink, w: FontWeight.w700))),
                    ),
                  ),
                ),
              ),
            ),

            // Bord arrondi de la feuille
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
    );
  }


    Widget _heroHalf(WonderData d, {required bool left}) {
    final bg = d.type.bgColor;
    return ClipPath(
      clipper: CompareDiagonalClipper(left: left),
      child: AnimatedSwitcher(
        duration: _swapDuration,
        child: Stack(
          key: ValueKey('half-$left-${d.type}'),
          fit: StackFit.expand,
          children: [
          Container(color: bg),
          Opacity(
            opacity: 0.38,
            child: Image.asset(d.type.homeBtn, fit: BoxFit.cover),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: left ? Alignment.topCenter : Alignment.bottomCenter,
                end: left ? Alignment.bottomCenter : Alignment.topCenter,
                colors: [bg.withValues(alpha: .2), bg.withValues(alpha: .95)],
                stops: const [0, .85],
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }

    Widget _heroLabel(WonderData d, {required bool alignEnd}) {
    final cross = alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final ta = alignEnd ? TextAlign.end : TextAlign.start;
    final label = Column(
      key: ValueKey('label-$alignEnd-${d.type}'),
      crossAxisAlignment: cross,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: CompareColors.ink.withValues(alpha: .55),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            d.regionTitle.toUpperCase(),
            textAlign: ta,
            style: compareText(CompareFonts.mono, 11, d.type.fgColor, ls: 2),
          ),
        ),
        const SizedBox(height: 10),
        Text(d.title, textAlign: ta, style: compareText(CompareFonts.yeseva, 34, Colors.white, h: 1)),
        const SizedBox(height: 6),
        Text(
          d.subTitle,
          textAlign: ta,
          style: compareText(CompareFonts.raleway, 15, Colors.white.withValues(alpha: .85), style: FontStyle.italic),
        ),
        const SizedBox(height: 14),
        CompareOutlineChip(label: 'CHANGE', onTap: () => widget.onChange(!alignEnd)),
      ],
    );
    // Les textes glissent depuis le côté opposé en fondu lors d'un échange.
    final from = Offset(alignEnd ? -0.25 : 0.25, 0);
    return AnimatedSwitcher(
      duration: _swapDuration,
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween<Offset>(begin: from, end: Offset.zero).animate(anim),
          child: child,
        ),
      ),
      layoutBuilder: (current, previous) => Stack(
        alignment: alignEnd ? Alignment.bottomRight : Alignment.topLeft,
        children: [...previous, if (current != null) current],
      ),
      child: label,
    );
  }

    Widget _roundBtn(IconData icon, String label, VoidCallback onTap, {double turns = 0}) => Semantics(
        button: true,
        label: label,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CompareColors.ink.withValues(alpha: .35),
              border: Border.all(color: CompareColors.cream.withValues(alpha: .35)),
            ),
            child: AnimatedRotation(
              turns: turns,
              duration: _swapDuration,
              curve: Curves.easeInOut,
              child: Icon(icon, color: CompareColors.cream, size: 22),
            ),
          ),
        ),
      );
}