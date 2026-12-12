import 'package:flutter/material.dart';
import 'package:wonders/common_libs.dart';
import 'package:wonders/logic/data/wonder_data.dart';
import 'package:wonders/ui/screens/compare/compare_theme.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_ctas.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_did_you_know.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_distance.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_hero.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_loading_view.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_numbers.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_quotes.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_timeline.dart';
import 'package:wonders/ui/screens/compare/widgets/compare_wonder_picker.dart';


class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  late WonderData _left;
  late WonderData _right;
  bool _loading = true;

  bool get _same => _left.type == _right.type;

  @override
  void initState() {
    super.initState();
    final all = wondersLogic.all;
    _left = all.firstWhere((w) => w.type == WonderType.colosseum, orElse: () => all[0]);
    _right = all.firstWhere((w) => w.type == WonderType.petra, orElse: () => all[1]);
    _simulateLoad();
  }

  Future<void> _simulateLoad() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 450));
    if (mounted) setState(() => _loading = false);
  }

  void _swap() => setState(() {
        final tmp = _left;
        _left = _right;
        _right = tmp;
      });

  Future<void> _change({required bool left}) async {
    final current = left ? _left : _right;
    final other = left ? _right : _left;
    final picked = await showModalBottomSheet<WonderData>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: CompareColors.ink.withValues(alpha: 0.62),
      builder: (_) => CompareWonderPicker(
        sideLabel: left ? 'LEFT SIDE' : 'RIGHT SIDE',
        fixed: other,
        initial: current,
        fixedIsLeft: !left,
      ),
    );
    if (picked == null || !mounted) return;
    setState(() => left ? _left = picked : _right = picked);
    _simulateLoad();
  }

  void _back() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go(ScreenPaths.home);
    }
  }

  /// Explore : ouvre le détail de la merveille (onglet 0).
  void _openWonder(WonderData w) => context.go(ScreenPaths.wonderDetails(w.type, tabIndex: 0));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CompareColors.cream,
      body: (_loading || _same)
          ? CompareLoadingView(
              showSameWonderBanner: _same,
              onChange: () => _change(left: false),
            )
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    const gap = SizedBox(height: 44);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CompareHero(
            leftWonder: _left,
            rightWonder: _right,
            onBack: _back,
            onSwap: _swap,
            onChange: (isLeft) => _change(left: isLeft),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CompareTimeline(leftWonder: _left, rightWonder: _right),
                gap,
                CompareNumbers(leftWonder: _left, rightWonder: _right),
                gap,
                CompareDistance(leftWonder: _left, rightWonder: _right),
                gap,
                CompareQuotes(leftWonder: _left, rightWonder: _right),
                gap,
                CompareDidYouKnow(leftWonder: _left, rightWonder: _right),
                gap,
                CompareCtas(leftWonder: _left, rightWonder: _right, onOpen: _openWonder),
              ],
            ),
          ),
        ],
      ),
    );
  }
}