import 'package:flutter/material.dart';

import '../money_colors.dart';

/// Scenic mountain-and-lake top header for the Money tab.
class MoneyHeader extends StatelessWidget {
  const MoneyHeader({
    super.key,
    required this.onMenuSelected,
  });

  final ValueChanged<String> onMenuSelected;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return SizedBox(
      height: topPadding + 146,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(painter: _MoneyLakeScenePainter()),
          Padding(
            padding: EdgeInsets.fromLTRB(20, topPadding + 8, 8, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: PopupMenuButton<String>(
                    icon: const Icon(
                      Icons.more_vert_rounded,
                      color: Color(0xFF1F2A2E),
                      size: 24,
                    ),
                    onSelected: onMenuSelected,
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'Refresh', child: Text('Refresh')),
                      PopupMenuItem(value: 'Get help', child: Text('Get help')),
                      PopupMenuItem(
                        value: 'Send feedback',
                        child: Text('Send feedback'),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const Text(
                  'Money',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF122328),
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Layered mountain, lake, shoreline, boulder, and seated person illustration.
class _MoneyLakeScenePainter extends CustomPainter {
  const _MoneyLakeScenePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sky
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h * 0.62),
      Paint()..color = MoneyColors.headerSky,
    );

    // Back mountain range
    final backHill = Path()
      ..moveTo(0, h * 0.56)
      ..quadraticBezierTo(w * 0.14, h * 0.24, w * 0.34, h * 0.42)
      ..quadraticBezierTo(w * 0.56, h * 0.18, w * 0.78, h * 0.36)
      ..quadraticBezierTo(w * 0.92, h * 0.14, w, h * 0.28)
      ..lineTo(w, h * 0.62)
      ..lineTo(0, h * 0.62)
      ..close();
    canvas.drawPath(backHill, Paint()..color = MoneyColors.mountainBack);

    // Middle mountain range
    final midHill = Path()
      ..moveTo(0, h * 0.60)
      ..quadraticBezierTo(w * 0.22, h * 0.36, w * 0.48, h * 0.52)
      ..quadraticBezierTo(w * 0.72, h * 0.22, w * 0.92, h * 0.16)
      ..lineTo(w, h * 0.24)
      ..lineTo(w, h * 0.62)
      ..lineTo(0, h * 0.62)
      ..close();
    canvas.drawPath(midHill, Paint()..color = MoneyColors.mountainMid);

    // Front darker hill strip
    final frontHill = Path()
      ..moveTo(0, h * 0.62)
      ..quadraticBezierTo(w * 0.18, h * 0.48, w * 0.36, h * 0.58)
      ..quadraticBezierTo(w * 0.65, h * 0.42, w, h * 0.54)
      ..lineTo(w, h * 0.62)
      ..close();
    canvas.drawPath(frontHill, Paint()..color = MoneyColors.mountainFront);

    // Calm blue lake
    final lakeRect = Rect.fromLTWH(0, h * 0.60, w, h * 0.40);
    canvas.drawRect(
      lakeRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [MoneyColors.lakeTop, MoneyColors.lakeBottom],
        ).createShader(lakeRect),
    );

    // Soft water reflection ripples
    final ripplePaint = Paint()..color = Colors.white.withValues(alpha: 0.10);
    final ripple1 = Path()
      ..moveTo(w * 0.20, h * 0.72)
      ..quadraticBezierTo(w * 0.45, h * 0.66, w * 0.74, h * 0.72)
      ..lineTo(w * 0.65, h * 0.78)
      ..quadraticBezierTo(w * 0.38, h * 0.74, w * 0.15, h * 0.78)
      ..close();
    canvas.drawPath(ripple1, ripplePaint);

    // Green shoreline along the bottom
    final shorePath = Path()
      ..moveTo(0, h * 0.94)
      ..quadraticBezierTo(w * 0.40, h * 0.88, w * 0.76, h * 0.92)
      ..lineTo(w, h * 0.91)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(shorePath, Paint()..color = const Color(0xFF4F8756));

    // Rock boulder on the right
    final rockPath = Path()
      ..moveTo(w * 0.64, h * 0.98)
      ..quadraticBezierTo(w * 0.68, h * 0.77, w * 0.77, h * 0.80)
      ..quadraticBezierTo(w * 0.84, h * 0.82, w * 0.85, h * 0.98)
      ..close();
    canvas.drawPath(rockPath, Paint()..color = const Color(0xFF5D6A68));

    // Rock highlight
    final rockShade = Path()
      ..moveTo(w * 0.66, h * 0.98)
      ..quadraticBezierTo(w * 0.70, h * 0.82, w * 0.77, h * 0.82)
      ..quadraticBezierTo(w * 0.73, h * 0.92, w * 0.74, h * 0.98)
      ..close();
    canvas.drawPath(rockShade, Paint()..color = const Color(0xFF707E7C));

    // Seated person looking at phone
    // Legs
    final legPaint = Paint()
      ..color = const Color(0xFF212B36)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.73, h * 0.79), Offset(w * 0.66, h * 0.82), legPaint);
    canvas.drawLine(Offset(w * 0.66, h * 0.82), Offset(w * 0.64, h * 0.95), legPaint);

    // Torso
    final shirt = Path()
      ..moveTo(w * 0.705, h * 0.66)
      ..lineTo(w * 0.74, h * 0.66)
      ..lineTo(w * 0.75, h * 0.80)
      ..lineTo(w * 0.70, h * 0.80)
      ..close();
    canvas.drawPath(shirt, Paint()..color = const Color(0xFF3F4F66));

    // Head & hair
    canvas.drawCircle(Offset(w * 0.715, h * 0.625), 5.5, Paint()..color = const Color(0xFFE0A37A));
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.717, h * 0.62), radius: 6),
      -1.2,
      3.4,
      true,
      Paint()..color = const Color(0xFF1F2428),
    );

    // Arm holding glowing phone
    canvas.drawLine(
      Offset(w * 0.71, h * 0.69),
      Offset(w * 0.675, h * 0.675),
      Paint()
        ..color = const Color(0xFF3F4F66)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
    canvas.save();
    canvas.translate(w * 0.668, h * 0.662);
    canvas.rotate(-0.4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 5, height: 9),
        const Radius.circular(1),
      ),
      Paint()..color = Colors.white,
    );
    canvas.restore();

    // Small diamond sparkle on bottom-right
    final sx = w * 0.96;
    final sy = h * 0.93;
    final spark = Path()
      ..moveTo(sx, sy - 6)
      ..lineTo(sx + 2, sy - 2)
      ..lineTo(sx + 6, sy)
      ..lineTo(sx + 2, sy + 2)
      ..lineTo(sx, sy + 6)
      ..lineTo(sx - 2, sy + 2)
      ..lineTo(sx - 6, sy)
      ..lineTo(sx - 2, sy - 2)
      ..close();
    canvas.drawPath(spark, Paint()..color = const Color(0xFFCDE2D4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
