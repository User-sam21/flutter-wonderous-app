import 'package:flutter/material.dart';

/// Couleurs, polices et style de texte du comparateur.
abstract final class CompareColors {
  static const cream = Color(0xFFF8ECE5);
  static const ink = Color(0xFF1E1B18);
  static const grey = Color(0xFF7D7873);
  static const greyLine = Color(0xFF9D9995);
  static const sand = Color(0xFFBEABA1);
  static const accent = Color(0xFFC47642);
  static const accentLight = Color(0xFFE4935D);
  static const body = Color(0xFF514F4D);
}

/// Noms de famille tels que déclarés dans pubspec.yaml (adaptez si besoin).
abstract final class CompareFonts {
  static const yeseva = 'Yeseva';
  static const tenor = 'Tenor';
  static const cinzel = 'Cinzel';
  static const raleway = 'Raleway';
  static const mono = 'B612Mono';
}

TextStyle compareText(
  String family,
  double size,
  Color color, {
  double ls = 0,
  FontWeight w = FontWeight.w400,
  double? h,
  FontStyle? style,
}) =>
    TextStyle(
      fontFamily: family,
      fontSize: size,
      color: color,
      letterSpacing: ls,
      fontWeight: w,
      height: h,
      fontStyle: style,
      decoration: TextDecoration.none,
    );