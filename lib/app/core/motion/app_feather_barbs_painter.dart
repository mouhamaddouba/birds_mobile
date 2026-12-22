import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Fine curved lines like the barbs of a feather, slowly drifting, with a
/// few glints rising through them.
class AppFeatherBarbsPainter extends CustomPainter {
  final double t;

  AppFeatherBarbsPainter({
    required this.t,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final shift = math.sin(t * 2 * math.pi) * 18;
    for (var i = 0; i < 22; i++) {
      final p = i / 22;
      final x0 = size.width * (p * 1.4 - 0.2) + shift;
      final path = Path()
        ..moveTo(x0, size.height + 10)
        ..quadraticBezierTo(
          x0 + 40 + 20 * math.sin(t * 2 * math.pi + p * 6),
          size.height * 0.45,
          x0 + 110,
          -10,
        );
      paint.color = Colors.white.withValues(alpha: 0.05 + 0.05 * math.sin(p * math.pi));
      canvas.drawPath(path, paint);
    }

    final glint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < 9; i++) {
      final seed = i * 0.618;
      final x = ((seed * 7.3) % 1) * size.width;
      final phase = (t + seed) % 1;
      final y = size.height - phase * (size.height + 20);
      glint.color = Colors.white.withValues(alpha: 0.2 * math.sin(phase * math.pi));
      canvas.drawCircle(Offset(x, y), 1.4 + (i % 3) * 0.8, glint);
    }
  }

  @override
  bool shouldRepaint(covariant AppFeatherBarbsPainter oldDelegate) => oldDelegate.t != t;
}
