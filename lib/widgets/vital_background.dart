import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme.dart';

class VitalFloatingBackground extends StatefulWidget {
  const VitalFloatingBackground({super.key});

  @override
  State<VitalFloatingBackground> createState() =>
      _VitalFloatingBackgroundState();
}

class _VitalFloatingBackgroundState extends State<VitalFloatingBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 24))
          ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _OrbPainter(t: _controller.value),
          );
        },
      ),
    );
  }
}

class _OrbPainter extends CustomPainter {
  final double t;
  const _OrbPainter({required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 28);

    void drawOrb(Color color, Offset center, double radius) {
      paint
        ..shader = RadialGradient(
          colors: [color.withValues(alpha: 0.3), Colors.transparent],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }

    final w = size.width;
    final h = size.height;

    final x1 = w * (0.18 + 0.06 * math.sin(2 * math.pi * t));
    final y1 = h * (0.22 + 0.05 * math.cos(2 * math.pi * t));

    final x2 = w * (0.78 + 0.05 * math.cos(2 * math.pi * (t + 0.33)));
    final y2 = h * (0.38 + 0.05 * math.sin(2 * math.pi * (t + 0.33)));

    final x3 = w * (0.52 + 0.07 * math.sin(2 * math.pi * (t + 0.66)));
    final y3 = h * (0.74 + 0.06 * math.cos(2 * math.pi * (t + 0.66)));

    drawOrb(kPrimary, Offset(x1, y1), 140);
    drawOrb(kAccent, Offset(x2, y2), 170);
    drawOrb(Colors.blueAccent, Offset(x3, y3), 160);
  }

  @override
  bool shouldRepaint(covariant _OrbPainter oldDelegate) => oldDelegate.t != t;
}
