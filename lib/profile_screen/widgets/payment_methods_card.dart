import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../profile_colors.dart';

/// "Set up payment methods 2/3" card with Bank account, RuPay credit card, and UPI Lite.
class PaymentMethodsCard extends StatelessWidget {
  const PaymentMethodsCard({
    super.key,
    required this.bankSubtitle,
    required this.upiLiteBalance,
    required this.onHeaderTap,
    required this.onBankTap,
    required this.onRupayTap,
    required this.onUpiLiteTap,
  });

  final String bankSubtitle;
  final String upiLiteBalance;
  final VoidCallback onHeaderTap;
  final VoidCallback onBankTap;
  final VoidCallback onRupayTap;
  final VoidCallback onUpiLiteTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: ProfileColors.cardSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(
          children: [
            InkWell(
              onTap: onHeaderTap,
              borderRadius: BorderRadius.circular(10),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Set up payment methods 2/3',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: ProfileColors.textPrimary,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 22,
                      color: ProfileColors.primaryBlue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _MethodTile(
                    iconWidget: const SizedBox(
                      width: 60,
                      height: 60,
                      child: Icon(
                        Icons.account_balance_outlined,
                        size: 30,
                        color: ProfileColors.primaryBlue,
                      ),
                    ),
                    title: 'Bank account',
                    subtitle: bankSubtitle,
                    subtitleColor: ProfileColors.textSecondary,
                    onTap: onBankTap,
                  ),
                ),
                Expanded(
                  child: _MethodTile(
                    iconWidget: const _DashedAddCardIcon(),
                    title: 'RuPay credit card',
                    subtitle: 'Pay with UPI',
                    subtitleColor: ProfileColors.textSecondary,
                    onTap: onRupayTap,
                  ),
                ),
                Expanded(
                  child: _MethodTile(
                    iconWidget: const SizedBox(
                      width: 60,
                      height: 60,
                      child: Icon(
                        Icons.bolt_rounded,
                        size: 34,
                        color: ProfileColors.primaryBlue,
                      ),
                    ),
                    title: 'UPI Lite',
                    subtitle: upiLiteBalance,
                    subtitleColor: ProfileColors.balanceAccent,
                    onTap: onUpiLiteTap,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.iconWidget,
    required this.title,
    required this.subtitle,
    required this.subtitleColor,
    required this.onTap,
  });

  final Widget iconWidget;
  final String title;
  final String subtitle;
  final Color subtitleColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Column(
          children: [
            iconWidget,
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.2,
                fontWeight: FontWeight.w500,
                color: ProfileColors.textPrimary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedAddCardIcon extends StatelessWidget {
  const _DashedAddCardIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: const Size.square(58),
            painter: const _DashedCirclePainter(color: Color(0xFFBFC6D4)),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: ProfileColors.softBlueCircle,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.credit_card_outlined,
              size: 22,
              color: ProfileColors.primaryBlue,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: ProfileColors.primaryBlue,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(
                Icons.add_rounded,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    final center = Offset(radius, radius);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    const dashCount = 16;
    const sweepPerDash = (2 * math.pi) / dashCount;
    const dashFraction = 0.55;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * sweepPerDash;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 1),
        startAngle,
        sweepPerDash * dashFraction,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter oldDelegate) =>
      oldDelegate.color != color;
}
