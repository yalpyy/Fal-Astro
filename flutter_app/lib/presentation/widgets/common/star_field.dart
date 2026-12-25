import 'dart:math';
import 'package:flutter/material.dart';

/// Yavaşça parıldayan yıldızlar. Yalnızca kendi katmanını boyar ve
/// "hareketi azalt" ayarında sabit kalır.
class StarField extends StatefulWidget {
  const StarField({super.key});

  @override
  State<StarField> createState() => _StarFieldState();
}

class _StarFieldState extends State<StarField>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: RepaintBoundary(
          child: CustomPaint(painter: _StarPainter(_controller)),
        ),
      );
}

class _StarPainter extends CustomPainter {
  final Animation<double> time;

  _StarPainter(this.time) : super(repaint: time);

  static final _stars = () {
    final r = Random(11);
    return List.generate(
      46,
      (i) => (
        x: r.nextDouble(),
        y: r.nextDouble(),
        size: i % 6 == 0 ? 5 + r.nextDouble() * 5 : 1 + r.nextDouble() * 1.4,
        phase: r.nextDouble() * 2 * pi,
        speed: 1 + r.nextInt(3),
      ),
    );
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final s in _stars) {
      final glow = .5 + .5 * sin(time.value * 2 * pi * s.speed + s.phase);
      final c = Offset(s.x * size.width, s.y * size.height);
      paint.color = (s.size > 4 ? const Color(0xFFFFE9A3) : Colors.white)
          .withAlpha((60 + 180 * glow).round());
      if (s.size < 4) {
        canvas.drawCircle(c, s.size, paint);
        continue;
      }
      final h = s.size * (.7 + .3 * glow), w = h * .6;
      canvas.drawPath(
        Path()
          ..moveTo(c.dx, c.dy - h)
          ..quadraticBezierTo(c.dx, c.dy, c.dx + w, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + h)
          ..quadraticBezierTo(c.dx, c.dy, c.dx - w, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - h),
        paint,
      );
    }
    // Döngü başında kayan yıldız
    final t = time.value / .12;
    if (t > 0 && t < 1) {
      final head = Offset(size.width * (.95 - .7 * t), size.height * (.06 + .2 * t));
      canvas.drawLine(
        head,
        head + Offset(size.width * .16, -size.height * .046),
        paint
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round
          ..color = Colors.white.withAlpha((200 * sin(t * pi)).round()),
      );
    }
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) => false;
}
