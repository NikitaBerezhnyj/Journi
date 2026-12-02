import 'dart:math';

import 'package:flutter/material.dart';

const iceFill = Color(0xFFC9DDF2);
const iceDeep = Color(0xFF234A72);

Color iceInk(BuildContext context) =>
    Theme.of(context).brightness == Brightness.light
    ? const Color(0xFF3F6E9F)
    : const Color(0xFF9CC3EA);

class DoneMark extends StatelessWidget {
  final double size;

  const DoneMark({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
      child: Icon(Icons.check_rounded, size: size * 0.62, color: cs.onPrimary),
    );
  }
}

class FrostMark extends StatelessWidget {
  final double size;

  const FrostMark({super.key, required this.size});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(color: iceFill, shape: BoxShape.circle),
    child: Icon(Icons.ac_unit_rounded, size: size * 0.56, color: iceDeep),
  );
}

class DaySlot extends StatelessWidget {
  final double size;
  final Color color;
  final bool dashed;

  const DaySlot({
    super.key,
    required this.size,
    required this.color,
    this.dashed = false,
  });

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _SlotPainter(color, dashed),
  );
}

class _SlotPainter extends CustomPainter {
  final Color color;
  final bool dashed;

  _SlotPainter(this.color, this.dashed);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = dashed ? 2.5 : 1.5;
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final circle = rect.deflate(stroke);

    if (!dashed) {
      canvas.drawOval(circle, paint);
      return;
    }
    const dashes = 12;
    const sweep = 2 * pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(circle, i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_SlotPainter old) =>
      old.color != color || old.dashed != dashed;
}
