import 'package:flutter/material.dart';

/// Clean multi-color Play triangle drawn with CustomPaint so no image asset is required.
class PlayTriangleIcon extends StatelessWidget {
  const PlayTriangleIcon({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _PlayTrianglePainter(),
    );
  }
}

class _PlayTrianglePainter extends CustomPainter {
  const _PlayTrianglePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final left = w * 0.14;
    final right = w * 0.90;
    final top = h * 0.08;
    final bottom = h * 0.92;
    final midY = h * 0.50;
    final tipX = w * 0.62;
    final midX = w * 0.56;

    // Blue left segment
    final bluePath = Path()
      ..moveTo(left, top)
      ..lineTo(midX, midY)
      ..lineTo(left, bottom)
      ..close();
    canvas.drawPath(bluePath, Paint()..color = const Color(0xFF4285F4));

    // Green top-left segment
    final greenPath = Path()
      ..moveTo(left, top)
      ..lineTo(tipX, h * 0.34)
      ..lineTo(midX, midY)
      ..close();
    canvas.drawPath(greenPath, Paint()..color = const Color(0xFF34A853));

    // Red bottom-left segment
    final redPath = Path()
      ..moveTo(left, bottom)
      ..lineTo(tipX, h * 0.66)
      ..lineTo(midX, midY)
      ..close();
    canvas.drawPath(redPath, Paint()..color = const Color(0xFFEA4335));

    // Yellow right tip segment
    final yellowPath = Path()
      ..moveTo(tipX, h * 0.34)
      ..lineTo(right, midY)
      ..lineTo(tipX, h * 0.66)
      ..lineTo(midX, midY)
      ..close();
    canvas.drawPath(yellowPath, Paint()..color = const Color(0xFFFBBC04));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
