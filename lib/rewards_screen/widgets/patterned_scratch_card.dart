import 'dart:math' as math;

import 'package:flutter/material.dart';

enum ScratchCardTheme { blue, orange }

/// Illustrated scratch card surface matching the Figma Rewards & Scratch card design.
class PatternedScratchCard extends StatelessWidget {
  const PatternedScratchCard({
    super.key,
    required this.theme,
    this.badgeText,
    this.borderRadius = 18,
    this.showShadow = true,
    this.tiltAngle = 0,
    this.child,
  });

  final ScratchCardTheme theme;
  final String? badgeText;
  final double borderRadius;
  final bool showShadow;
  final double tiltAngle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final isBlue = theme == ScratchCardTheme.blue;
    final gradientColors = isBlue
        ? const [Color(0xFF4F95FF), Color(0xFF2875F0)]
        : const [Color(0xFFFFC15E), Color(0xFFF58A1F)];
    final patternColor = isBlue
        ? const Color(0xFF1F63D1).withValues(alpha: 0.42)
        : const Color(0xFFD96B00).withValues(alpha: 0.28);
    final accentColor = isBlue
        ? const Color(0xFF7CB4FF).withValues(alpha: 0.48)
        : const Color(0xFFFFD891).withValues(alpha: 0.55);
    final shadowColor = isBlue
        ? const Color(0xFF1A73E8).withValues(alpha: 0.28)
        : const Color(0xFFF57C00).withValues(alpha: 0.28);

    final card = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _ScratchPatternPainter(
                theme: theme,
                patternColor: patternColor,
                accentColor: accentColor,
              ),
            ),
            ?child,
            if (badgeText != null)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3.5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.48),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badgeText!,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    if (tiltAngle == 0) return card;
    return Transform.rotate(angle: tiltAngle, child: card);
  }
}

class _ScratchPatternPainter extends CustomPainter {
  const _ScratchPatternPainter({
    required this.theme,
    required this.patternColor,
    required this.accentColor,
  });

  final ScratchCardTheme theme;
  final Color patternColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final darkFill = Paint()..color = patternColor;
    final lightFill = Paint()..color = accentColor;
    final darkStroke = Paint()
      ..color = patternColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.02).clamp(1.6, 3.2)
      ..strokeCap = StrokeCap.round;

    // Soft glossy diagonal highlight band across card
    final sheen = Path()
      ..moveTo(0, h * 0.28)
      ..lineTo(w * 0.56, 0)
      ..lineTo(w * 0.80, 0)
      ..lineTo(0, h * 0.50)
      ..close();
    canvas.drawPath(sheen, Paint()..color = Colors.white.withValues(alpha: 0.09));

    if (theme == ScratchCardTheme.blue) {
      // Starburst firework (top-left)
      final center = Offset(w * 0.24, h * 0.30);
      for (int i = 0; i < 10; i++) {
        final angle = (i * math.pi * 2) / 10;
        final inner = Offset(
          center.dx + math.cos(angle) * (w * 0.05),
          center.dy + math.sin(angle) * (w * 0.05),
        );
        final outer = Offset(
          center.dx + math.cos(angle) * (w * 0.13),
          center.dy + math.sin(angle) * (w * 0.13),
        );
        canvas.drawLine(inner, outer, darkStroke);
      }

      // Ribbon rosette (top-center)
      canvas.drawCircle(Offset(w * 0.52, h * 0.20), w * 0.085, darkFill);
      canvas.drawCircle(Offset(w * 0.52, h * 0.20), w * 0.045, lightFill);
      final tail1 = Path()
        ..moveTo(w * 0.48, h * 0.26)
        ..lineTo(w * 0.44, h * 0.37)
        ..lineTo(w * 0.51, h * 0.33)
        ..close();
      final tail2 = Path()
        ..moveTo(w * 0.56, h * 0.26)
        ..lineTo(w * 0.60, h * 0.37)
        ..lineTo(w * 0.53, h * 0.33)
        ..close();
      canvas.drawPath(tail1, darkFill);
      canvas.drawPath(tail2, darkFill);

      // Tilted banknote (right)
      canvas.save();
      canvas.translate(w * 0.78, h * 0.34);
      canvas.rotate(0.28);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: w * 0.22, height: w * 0.13),
          const Radius.circular(4),
        ),
        darkFill,
      );
      canvas.drawCircle(Offset.zero, w * 0.032, lightFill);
      canvas.restore();

      // Trophy cup (bottom-left)
      final cup = Path()
        ..moveTo(w * 0.17, h * 0.64)
        ..lineTo(w * 0.34, h * 0.64)
        ..quadraticBezierTo(w * 0.33, h * 0.78, w * 0.255, h * 0.80)
        ..quadraticBezierTo(w * 0.18, h * 0.78, w * 0.17, h * 0.64)
        ..close();
      canvas.drawPath(cup, darkFill);
      canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.255, h * 0.84), width: w * 0.12, height: h * 0.035),
        darkFill,
      );

      // Gift bag (bottom-right)
      canvas.save();
      canvas.translate(w * 0.72, h * 0.74);
      canvas.rotate(-0.18);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: w * 0.22, height: w * 0.22),
          const Radius.circular(5),
        ),
        darkFill,
      );
      canvas.drawLine(
        Offset(-w * 0.05, -w * 0.11),
        Offset(-w * 0.05, w * 0.11),
        Paint()
          ..color = accentColor
          ..strokeWidth = w * 0.03,
      );
      canvas.drawArc(
        Rect.fromCenter(center: Offset(0, -w * 0.11), width: w * 0.11, height: w * 0.09),
        math.pi,
        math.pi,
        false,
        darkStroke,
      );
      canvas.restore();
    } else {
      // Warm orange theme: storefront awnings + gift boxes + trophy + confetti
      // Storefront icon (top-left)
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.25, h * 0.30), width: w * 0.22, height: w * 0.15),
          const Radius.circular(4),
        ),
        darkFill,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.25, h * 0.21), width: w * 0.25, height: w * 0.065),
          const Radius.circular(3),
        ),
        lightFill,
      );

      // Gift box (center-left bottom)
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.30, h * 0.73), width: w * 0.20, height: w * 0.17),
          const Radius.circular(4),
        ),
        darkFill,
      );
      canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.30, h * 0.73), width: w * 0.04, height: w * 0.17),
        lightFill,
      );
      canvas.drawRect(
        Rect.fromCenter(center: Offset(w * 0.30, h * 0.65), width: w * 0.23, height: w * 0.05),
        darkFill,
      );

      // Trophy badge (top-right)
      canvas.drawCircle(Offset(w * 0.72, h * 0.29), w * 0.10, darkFill);
      canvas.drawCircle(Offset(w * 0.72, h * 0.29), w * 0.05, lightFill);

      // Storefront (bottom-right)
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.74, h * 0.74), width: w * 0.22, height: w * 0.15),
          const Radius.circular(4),
        ),
        darkFill,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.74, h * 0.65), width: w * 0.25, height: w * 0.065),
          const Radius.circular(3),
        ),
        lightFill,
      );
    }

    // Scattered confetti dots and curved arcs
    final dotOffsets = [
      Offset(w * 0.12, h * 0.16),
      Offset(w * 0.38, h * 0.44),
      Offset(w * 0.64, h * 0.12),
      Offset(w * 0.88, h * 0.52),
      Offset(w * 0.14, h * 0.50),
      Offset(w * 0.52, h * 0.88),
      Offset(w * 0.88, h * 0.18),
      Offset(w * 0.42, h * 0.68),
    ];
    for (int i = 0; i < dotOffsets.length; i++) {
      canvas.drawCircle(
        dotOffsets[i],
        w * (i.isEven ? 0.018 : 0.013),
        i.isEven ? lightFill : darkFill,
      );
    }

    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.60, h * 0.46), width: w * 0.09, height: w * 0.09),
      0.2,
      2.3,
      false,
      darkStroke,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.36, h * 0.16), width: w * 0.08, height: w * 0.08),
      2.0,
      2.2,
      false,
      darkStroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ScratchPatternPainter oldDelegate) =>
      oldDelegate.theme != theme;
}
