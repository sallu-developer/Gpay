import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// Horizontal promotional banner carousel with peeking next card and pill indicator.
class PromoBannerCarousel extends StatefulWidget {
  const PromoBannerCarousel({
    super.key,
    required this.items,
    required this.onBannerTap,
  });

  final List<PromoBannerItem> items;
  final ValueChanged<PromoBannerItem> onBannerTap;

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  late final PageController _pageController;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    // Leaves a peek of the next card on the right edge like the reference design.
    _pageController = PageController(viewportFraction: 0.90);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 148,
          child: PageView.builder(
            controller: _pageController,
            padEnds: false,
            itemCount: widget.items.length,
            onPageChanged: (index) => setState(() => _activeIndex = index),
            itemBuilder: (context, index) {
              final item = widget.items[index];
              final leftPad = index == 0 ? 16.0 : 6.0;
              final rightPad = index == widget.items.length - 1 ? 16.0 : 6.0;
              return Padding(
                padding: EdgeInsets.only(left: leftPad, right: rightPad),
                child: _BannerCard(
                  item: item,
                  onTap: () => widget.onBannerTap(item),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.items.length, (index) {
            final isActive = index == _activeIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive
                    ? HomeColors.primaryBlue
                    : HomeColors.dotInactive,
                borderRadius: BorderRadius.circular(99),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  const _BannerCard({
    required this.item,
    required this.onTap,
  });

  final PromoBannerItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSky = item.isPrimarySkyTheme;

    return Material(
      color: isSky ? const Color(0xFF9FD6EF) : HomeColors.background,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: isSky
                ? null
                : Border.all(color: HomeColors.borderLight, width: 1.2),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (item.imageAsset != null)
                Image.asset(item.imageAsset!, fit: BoxFit.cover)
              else if (isSky)
                const CustomPaint(painter: _RechargeSkyScenePainter())
              else
                const CustomPaint(painter: _SecondaryCardAccentPainter()),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 140, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: HomeColors.textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.32,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF2B2F33),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      item.ctaLabel,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: HomeColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom sky + clouds + hills + glowing charging phone illustration for banner 1.
class _RechargeSkyScenePainter extends CustomPainter {
  const _RechargeSkyScenePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sky gradient
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF8FD0EE), Color(0xFFCDEAF7)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    // Soft clouds
    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.65);
    _drawCloud(canvas, Offset(w * 0.42, h * 0.24), 22, cloudPaint);
    _drawCloud(canvas, Offset(w * 0.62, h * 0.18), 18, cloudPaint);
    _drawCloud(canvas, Offset(w * 0.87, h * 0.22), 20, cloudPaint);

    // Distant cityscape silhouette
    final cityPaint = Paint()..color = const Color(0xFF7EB4D6);
    final buildings = [
      Rect.fromLTWH(w * 0.56, h * 0.46, w * 0.05, h * 0.35),
      Rect.fromLTWH(w * 0.62, h * 0.38, w * 0.06, h * 0.42),
      Rect.fromLTWH(w * 0.69, h * 0.48, w * 0.05, h * 0.32),
      Rect.fromLTWH(w * 0.75, h * 0.40, w * 0.05, h * 0.40),
      Rect.fromLTWH(w * 0.82, h * 0.44, w * 0.06, h * 0.36),
    ];
    for (final rect in buildings) {
      canvas.drawRect(rect, cityPaint);
    }

    // Back green hill
    final hillBack = Path()
      ..moveTo(0, h * 0.78)
      ..quadraticBezierTo(w * 0.28, h * 0.58, w * 0.54, h * 0.80)
      ..quadraticBezierTo(w * 0.78, h * 0.62, w, h * 0.74)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hillBack, Paint()..color = const Color(0xFF6AA66A));

    // Front darker green hill
    final hillFront = Path()
      ..moveTo(0, h * 0.88)
      ..quadraticBezierTo(w * 0.35, h * 0.72, w * 0.65, h * 0.84)
      ..quadraticBezierTo(w * 0.85, h * 0.76, w, h * 0.84)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hillFront, Paint()..color = const Color(0xFF3E7A40));

    // Glowing path leading to phone
    final pathGlow = Path()
      ..moveTo(w * 0.68, h * 0.68)
      ..lineTo(w * 0.78, h * 0.68)
      ..lineTo(w * 0.84, h)
      ..lineTo(w * 0.61, h)
      ..close();
    canvas.drawPath(
      pathGlow,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF6C244), Color(0xFFDA8E1F)],
        ).createShader(Rect.fromLTWH(w * 0.61, h * 0.68, w * 0.23, h * 0.32)),
    );

    // Charging phone stand
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.73, h * 0.44), width: 42, height: 66),
      const Radius.circular(7),
    );
    canvas.drawRRect(phoneRect, Paint()..color = const Color(0xFF1F2A38));

    final screenRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.73, h * 0.44), width: 36, height: 58),
      const Radius.circular(5),
    );
    canvas.drawRRect(
      screenRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFF1C1), Color(0xFFFFCA58)],
        ).createShader(screenRect.outerRect),
    );

    // Battery bars on phone
    final barPaint = Paint()..color = Colors.white.withValues(alpha: 0.9);
    for (int i = 0; i < 4; i++) {
      final y = h * 0.54 - (i * 9);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.73, y), width: 26, height: 5),
          const Radius.circular(2),
        ),
        barPaint,
      );
    }

    // Lightning badge at top of phone
    canvas.drawCircle(
      Offset(w * 0.73, h * 0.22),
      11,
      Paint()..color = const Color(0xFFFFFFFF),
    );
    final bolt = Path()
      ..moveTo(w * 0.735, h * 0.16)
      ..lineTo(w * 0.715, h * 0.225)
      ..lineTo(w * 0.732, h * 0.225)
      ..lineTo(w * 0.725, h * 0.28)
      ..lineTo(w * 0.748, h * 0.212)
      ..lineTo(w * 0.732, h * 0.212)
      ..close();
    canvas.drawPath(bolt, Paint()..color = const Color(0xFFF9AB00));

    // Floating ₹ bubble
    canvas.drawCircle(
      Offset(w * 0.87, h * 0.37),
      13,
      Paint()..color = Colors.white.withValues(alpha: 0.92),
    );
    final rupeePainter = TextPainter(
      text: const TextSpan(
        text: '₹',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1A73E8),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    rupeePainter.paint(
      canvas,
      Offset(w * 0.87 - rupeePainter.width / 2, h * 0.37 - rupeePainter.height / 2),
    );

    // Stylized person on the right holding a phone
    final hairPaint = Paint()..color = const Color(0xFF2B2118);
    final skinPaint = Paint()..color = const Color(0xFFE0A37A);
    final shirtPaint = Paint()..color = const Color(0xFFF7C948);
    final pantsPaint = Paint()..color = const Color(0xFFD65A9F);

    // Head & hair
    canvas.drawCircle(Offset(w * 0.90, h * 0.56), 7, skinPaint);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.905, h * 0.555), radius: 8),
      -0.8,
      3.5,
      true,
      hairPaint,
    );
    // Torso
    final torso = Path()
      ..moveTo(w * 0.885, h * 0.63)
      ..lineTo(w * 0.92, h * 0.63)
      ..lineTo(w * 0.935, h * 0.84)
      ..lineTo(w * 0.875, h * 0.84)
      ..close();
    canvas.drawPath(torso, shirtPaint);
    // Skirt/pants
    canvas.drawRect(
      Rect.fromLTWH(w * 0.875, h * 0.84, w * 0.06, h * 0.16),
      pantsPaint,
    );
    // Small arm & device
    canvas.drawLine(
      Offset(w * 0.885, h * 0.66),
      Offset(w * 0.845, h * 0.60),
      Paint()
        ..color = const Color(0xFFF7C948)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.84, h * 0.57), width: 7, height: 11),
        const Radius.circular(1.5),
      ),
      Paint()..color = const Color(0xFF1F2A38),
    );
  }

  void _drawCloud(Canvas canvas, Offset center, double radius, Paint paint) {
    canvas.drawCircle(center, radius * 0.55, paint);
    canvas.drawCircle(center + Offset(-radius * 0.5, radius * 0.14), radius * 0.42, paint);
    canvas.drawCircle(center + Offset(radius * 0.52, radius * 0.14), radius * 0.40, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Subtle accent graphic for the second carousel card.
class _SecondaryCardAccentPainter extends CustomPainter {
  const _SecondaryCardAccentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      Offset(size.width * 0.92, size.height * 0.25),
      44,
      Paint()..color = const Color(0xFFE8F0FE),
    );
    canvas.drawCircle(
      Offset(size.width * 0.84, size.height * 0.82),
      32,
      Paint()..color = const Color(0xFFF0F4F9),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
