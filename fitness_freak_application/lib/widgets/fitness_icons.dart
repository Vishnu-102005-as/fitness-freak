import 'package:flutter/material.dart';

/// Custom ECG Heartbeat Pulse wave icon for "Run"
class PulseWaveIcon extends StatelessWidget {
  final Color color;
  final double size;

  const PulseWaveIcon({super.key, required this.color, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.7),
      painter: _PulseWavePainter(color: color),
    );
  }
}

class _PulseWavePainter extends CustomPainter {
  final Color color;

  _PulseWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.05, h * 0.55)
      ..lineTo(w * 0.30, h * 0.55)
      ..lineTo(w * 0.44, h * 0.08)
      ..lineTo(w * 0.58, h * 0.92)
      ..lineTo(w * 0.72, h * 0.55)
      ..lineTo(w * 0.95, h * 0.55);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PulseWavePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Custom Dumbbell icon (`|H|`) matching Page 2, Page 3, Page 7
class DumbbellIcon extends StatelessWidget {
  final Color color;
  final double size;

  const DumbbellIcon({super.key, required this.color, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.65),
      painter: _DumbbellPainter(color: color),
    );
  }
}

class _DumbbellPainter extends CustomPainter {
  final Color color;

  _DumbbellPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    // Outer left vertical bar (shorter)
    canvas.drawLine(Offset(w * 0.12, h * 0.25), Offset(w * 0.12, h * 0.75), paint);
    // Inner left vertical bar (taller)
    canvas.drawLine(Offset(w * 0.26, h * 0.10), Offset(w * 0.26, h * 0.90), paint);
    // Center horizontal bar
    canvas.drawLine(Offset(w * 0.26, h * 0.50), Offset(w * 0.74, h * 0.50), paint);
    // Inner right vertical bar (taller)
    canvas.drawLine(Offset(w * 0.74, h * 0.10), Offset(w * 0.74, h * 0.90), paint);
    // Outer right vertical bar (shorter)
    canvas.drawLine(Offset(w * 0.88, h * 0.25), Offset(w * 0.88, h * 0.75), paint);
  }

  @override
  bool shouldRepaint(covariant _DumbbellPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Custom Swim Wave icon with swimmer head circle matching Page 3
class SwimWaveIcon extends StatelessWidget {
  final Color color;
  final double size;

  const SwimWaveIcon({super.key, required this.color, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.75),
      painter: _SwimWavePainter(color: color),
    );
  }
}

class _SwimWavePainter extends CustomPainter {
  final Color color;

  _SwimWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    // Small circle above wave
    canvas.drawCircle(Offset(w * 0.65, h * 0.18), h * 0.11, paint);

    // Top wave
    final path1 = Path()
      ..moveTo(w * 0.08, h * 0.55)
      ..quadraticBezierTo(w * 0.28, h * 0.35, w * 0.50, h * 0.55)
      ..quadraticBezierTo(w * 0.72, h * 0.75, w * 0.92, h * 0.55);
    canvas.drawPath(path1, paint);

    // Bottom wave
    final path2 = Path()
      ..moveTo(w * 0.08, h * 0.85)
      ..quadraticBezierTo(w * 0.28, h * 0.65, w * 0.50, h * 0.85)
      ..quadraticBezierTo(w * 0.72, h * 1.05, w * 0.92, h * 0.85);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant _SwimWavePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Fork & Knife icon matching Page 2 & Page 7
class MealForkKnifeIcon extends StatelessWidget {
  final Color color;
  final double size;

  const MealForkKnifeIcon({super.key, required this.color, this.size = 26});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _MealForkKnifePainter(color: color),
    );
  }
}

class _MealForkKnifePainter extends CustomPainter {
  final Color color;

  _MealForkKnifePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    // Fork tines (left side)
    canvas.drawLine(Offset(w * 0.20, h * 0.12), Offset(w * 0.20, h * 0.42), paint);
    canvas.drawLine(Offset(w * 0.33, h * 0.12), Offset(w * 0.33, h * 0.42), paint);
    canvas.drawLine(Offset(w * 0.46, h * 0.12), Offset(w * 0.46, h * 0.42), paint);

    // Fork curve & stem
    final forkCurve = Path()
      ..moveTo(w * 0.20, h * 0.40)
      ..quadraticBezierTo(w * 0.20, h * 0.54, w * 0.33, h * 0.54)
      ..quadraticBezierTo(w * 0.46, h * 0.54, w * 0.46, h * 0.40);
    canvas.drawPath(forkCurve, paint);
    canvas.drawLine(Offset(w * 0.33, h * 0.54), Offset(w * 0.33, h * 0.88), paint);

    // Knife (right side)
    final knifePath = Path()
      ..moveTo(w * 0.78, h * 0.12)
      ..quadraticBezierTo(w * 0.62, h * 0.25, w * 0.64, h * 0.55)
      ..lineTo(w * 0.78, h * 0.55)
      ..close();
    canvas.drawPath(knifePath, paint);
    canvas.drawLine(Offset(w * 0.78, h * 0.55), Offset(w * 0.78, h * 0.88), paint);
  }

  @override
  bool shouldRepaint(covariant _MealForkKnifePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Note pad icon matching Page 2 & Page 7
class NotePadIcon extends StatelessWidget {
  final Color color;
  final double size;

  const NotePadIcon({super.key, required this.color, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _NotePadPainter(color: color),
    );
  }
}

class _NotePadPainter extends CustomPainter {
  final Color color;

  _NotePadPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.16, h * 0.12, w * 0.68, h * 0.76),
      const Radius.circular(5),
    );
    canvas.drawRRect(rect, paint);

    canvas.drawLine(Offset(w * 0.32, h * 0.36), Offset(w * 0.68, h * 0.36), paint);
    canvas.drawLine(Offset(w * 0.32, h * 0.52), Offset(w * 0.68, h * 0.52), paint);
    canvas.drawLine(Offset(w * 0.32, h * 0.68), Offset(w * 0.54, h * 0.68), paint);
  }

  @override
  bool shouldRepaint(covariant _NotePadPainter oldDelegate) =>
      oldDelegate.color != color;
}

