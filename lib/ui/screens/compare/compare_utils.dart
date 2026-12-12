import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:wonders/logic/data/wonder_data.dart';

/// Formatage et calculs du comparateur.
String fmtYear(int y) => y < 0 ? '${-y} BCE' : (y == 0 ? '0' : '$y CE');

String fmtInt(int n) {
  final s = n.abs().toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return n < 0 ? '-$buf' : buf.toString();
}

String fmtLat(double v) => '${v.abs().toStringAsFixed(2)}°${v >= 0 ? 'N' : 'S'}';
String fmtLng(double v) => '${v.abs().toStringAsFixed(2)}°${v >= 0 ? 'E' : 'W'}';

double haversineKm(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371.0;
  final k = math.pi / 180;
  final dLat = (lat2 - lat1) * k;
  final dLng = (lng2 - lng1) * k;
  final a = math.pow(math.sin(dLat / 2), 2) +
      math.cos(lat1 * k) * math.cos(lat2 * k) * math.pow(math.sin(dLng / 2), 2);
  return 2 * r * math.asin(math.sqrt(a));
}

int yearsToBuild(WonderData w) => (w.endYr - w.startYr).abs();
int ageToday(WonderData w) => DateTime.now().year - w.startYr;

void drawDashedPath(Canvas c, Path p, Paint paint, double dash, double gap) {
  for (final m in p.computeMetrics()) {
    double d = 0;
    while (d < m.length) {
      c.drawPath(m.extractPath(d, math.min(d + dash, m.length)), paint);
      d += dash + gap;
    }
  }
}