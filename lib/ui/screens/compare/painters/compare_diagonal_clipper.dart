import 'package:flutter/material.dart';

class CompareDiagonalClipper extends CustomClipper<Path> {
  CompareDiagonalClipper({required this.left});
  final bool left;

  @override
  Path getClip(Size s) {
    final p = Path();
    if (left) {
      p
        ..moveTo(0, 0)
        ..lineTo(s.width * .62, 0)
        ..lineTo(s.width * .38, s.height)
        ..lineTo(0, s.height);
    } else {
      p
        ..moveTo(s.width * .62, 0)
        ..lineTo(s.width, 0)
        ..lineTo(s.width, s.height)
        ..lineTo(s.width * .38, s.height);
    }
    return p..close();
  }

  @override
  bool shouldReclip(CompareDiagonalClipper old) => old.left != left;
}