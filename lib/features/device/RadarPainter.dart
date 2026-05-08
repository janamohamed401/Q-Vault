import 'package:flutter/material.dart';

class RadarPainter extends CustomPainter {
  final double value;

  RadarPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..isAntiAlias = true;

    const waves = 5;

    for (int i = 0; i < waves; i++) {
      final progress = (value + i * 0.2) % 1.0;

      final eased = Curves.easeOut.transform(progress);

      final opacity = (1.0 - eased).clamp(0.0, 1.0);

      paint.color = Colors.cyanAccent.withOpacity(opacity * 0.7);

      final radius = eased * maxRadius;

      canvas.drawCircle(center, radius, paint);
    }

    final glowPaint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 10, glowPaint);

    final dotPaint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 3, dotPaint);
  }

  @override
  bool shouldRepaint(covariant RadarPainter oldDelegate) {
    return oldDelegate.value != value;
  }
}