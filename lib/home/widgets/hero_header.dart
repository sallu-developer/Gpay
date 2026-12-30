import 'package:flutter/material.dart';

import '../home_colors.dart';

/// Top sky-blue hero banner with floating search pill, profile avatar, and loan CTA.
class HeroHeader extends StatelessWidget {
  const HeroHeader({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.onProfileTap,
    required this.onApplyTap,
    this.onSearchTap,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onProfileTap;
  final VoidCallback onApplyTap;
  final VoidCallback? onSearchTap;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppHomeColors.heroSkyTop, AppHomeColors.heroSkyBottom],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: _LoansHeroScenePainter()),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, topPadding + 10, 16, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: searchController,
                          readOnly: onSearchTap != null,
                          onTap: onSearchTap,
                          onChanged: onSearchChanged,
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppHomeColors.textPrimary,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Pay friends and merchants',
                            hintStyle: TextStyle(
                              fontSize: 14.5,
                              color: AppHomeColors.textHint,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: AppHomeColors.textPrimary,
                              size: 22,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: onProfileTap,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF6D4C41), Color(0xFF2E1E19)],
                          ),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 22,
                          color: Color(0xFFF3D7C8),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  'Safe, simple,\nflexible loans',
                  style: TextStyle(
                    fontSize: 21,
                    height: 1.18,
                    fontWeight: FontWeight.w600,
                    color: AppHomeColors.textPrimary,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 22),
                InkWell(
                  onTap: onApplyTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Apply now',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppHomeColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: const BoxDecoration(
                          color: AppHomeColors.primaryBlue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ],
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

/// Vector illustration painted on the right side of the hero banner.
class _LoansHeroScenePainter extends CustomPainter {
  const _LoansHeroScenePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft clouds
    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.45);
    canvas.drawCircle(Offset(w * 0.42, h * 0.62), 26, cloudPaint);
    canvas.drawCircle(Offset(w * 0.49, h * 0.58), 22, cloudPaint);
    canvas.drawCircle(Offset(w * 0.56, h * 0.64), 20, cloudPaint);
    canvas.drawCircle(Offset(w * 0.78, h * 0.50), 22, cloudPaint);

    // Distant green hill strip along the bottom
    final hillPaint = Paint()..color = const Color(0xFFB5D9A5);
    final hillPath = Path()
      ..moveTo(0, h * 0.90)
      ..quadraticBezierTo(w * 0.25, h * 0.80, w * 0.52, h * 0.88)
      ..quadraticBezierTo(w * 0.78, h * 0.78, w, h * 0.86)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hillPath, hillPaint);

    // Small yellow car badge
    final badgeBg = Paint()..color = Colors.white.withValues(alpha: 0.92);
    canvas.drawCircle(Offset(w * 0.66, h * 0.61), 16, badgeBg);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.66, h * 0.62), width: 18, height: 8),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFE0A82E),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.66, h * 0.585), width: 11, height: 6),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFFF6C65B),
    );

    // Small house badge
    canvas.drawCircle(Offset(w * 0.73, h * 0.52), 12, badgeBg);
    final roof = Path()
      ..moveTo(w * 0.71, h * 0.52)
      ..lineTo(w * 0.73, h * 0.49)
      ..lineTo(w * 0.75, h * 0.52)
      ..close();
    canvas.drawPath(roof, Paint()..color = const Color(0xFF4F81C7));
    canvas.drawRect(
      Rect.fromCenter(center: Offset(w * 0.73, h * 0.535), width: 10, height: 7),
      Paint()..color = const Color(0xFFD9E6F7),
    );

    // Coin stack behind character
    final coinDark = Paint()..color = const Color(0xFFDDAC46);
    final coinLight = Paint()..color = const Color(0xFFF3CF72);
    for (int i = 0; i < 4; i++) {
      final y = h * 0.92 - (i * 8);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.74, y), width: 30, height: 7),
          const Radius.circular(3),
        ),
        i.isEven ? coinDark : coinLight,
      );
    }

    // Floating rupee coin
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.69),
      13,
      Paint()..color = const Color(0xFFE7BA52),
    );
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.69),
      10,
      Paint()..color = const Color(0xFFF5D57A),
    );
    final rp = TextPainter(
      text: const TextSpan(
        text: '₹',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: Color(0xFF8C6214),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    rp.paint(canvas, Offset(w * 0.76 - rp.width / 2, h * 0.69 - rp.height / 2));

    // Phone held in hand on right edge
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.82, h * 0.52, w * 0.16, h * 0.44),
      const Radius.circular(10),
    );
    canvas.drawRRect(phoneRect, Paint()..color = const Color(0xFF28353B));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.835, h * 0.555, w * 0.13, h * 0.37),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFF6F8F72),
    );
    // Green note popping inside phone
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.85, h * 0.59, w * 0.10, h * 0.21),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF42A85A),
    );
    // Gold coins falling under phone
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.89, h * 0.83), width: 14, height: 10),
      coinLight,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.92, h * 0.87), width: 16, height: 10),
      coinDark,
    );

    // Cute pill character with sunglasses
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.66, h * 0.84), width: 32, height: 30),
      const Radius.circular(12),
    );
    canvas.drawRRect(body, Paint()..color = const Color(0xFFE07A43));
    // Sunglasses
    final glassesPaint = Paint()..color = const Color(0xFF263238);
    canvas.drawRect(
      Rect.fromCenter(center: Offset(w * 0.66, h * 0.81), width: 22, height: 6),
      glassesPaint,
    );
    // Smile
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.66, h * 0.855), width: 10, height: 7),
      0.1,
      2.9,
      false,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    // Tiny legs
    final legPaint = Paint()
      ..color = const Color(0xFF355C8C)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.635, h * 0.92), Offset(w * 0.625, h * 0.985), legPaint);
    canvas.drawLine(Offset(w * 0.685, h * 0.92), Offset(w * 0.695, h * 0.985), legPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
