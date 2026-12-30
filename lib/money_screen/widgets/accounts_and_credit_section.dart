import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../money_colors.dart';
import '../money_models.dart';

/// Linked bank accounts list, CIBIL score row, and "Credits for you" cards.
class AccountsAndCreditSection extends StatelessWidget {
  const AccountsAndCreditSection({
    super.key,
    required this.accounts,
    required this.revealedBalances,
    required this.onToggleBalance,
    required this.onCibilTap,
    required this.onCreditTap,
  });

  final List<BankAccountItem> accounts;
  final Set<String> revealedBalances;
  final ValueChanged<BankAccountItem> onToggleBalance;
  final VoidCallback onCibilTap;
  final ValueChanged<String> onCreditTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...accounts.map((account) {
          final isRevealed = revealedBalances.contains(account.bankKey);
          return InkWell(
            onTap: () => onToggleBalance(account),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              child: Row(
                children: [
                  _BankBadge(bankKey: account.bankKey),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${account.name} ${account.maskedNumber}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                            color: MoneyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          account.accountType,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: MoneyColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isRevealed ? '${account.Balance} ()' : 'Check balance',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isRevealed
                          ? MoneyColors.positiveTeal
                          : MoneyColors.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        InkWell(
          onTap: onCibilTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            child: Row(
              children: [
                const _CibilGaugeBadge(),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CIBIL score',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w500,
                          color: MoneyColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tap for full report',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: MoneyColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      MoneyDummyData.cibilScore,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: MoneyColors.textPrimary,
                      ),
                    ),
                    Text(
                      MoneyDummyData.cibilStatus,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: MoneyColors.positiveTeal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Credits for you',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: MoneyColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: _CreditOfferCard(
                  icon: Icons.savings_outlined,
                  iconColor: const Color(0xFFD99B16),
                  title: 'Personal loan',
                  subtitle: 'Up to 10 lakh, instant approval',
                  onApply: () => onCreditTap('Personal loan'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CreditOfferCard(
                  icon: Icons.credit_card_outlined,
                  iconColor: const Color(0xFFE91E63),
                  badgeText: '₹0 joining fee',
                  title: 'Credit card',
                  subtitle: 'Save up to ₹12,000 yearly',
                  onApply: () => onCreditTap('Credit card'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BankBadge extends StatelessWidget {
  const _BankBadge({required this.bankKey});

  final String bankKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: MoneyColors.borderLight, width: 1.1),
      ),
      alignment: Alignment.center,
      child: Image.asset('assets/images/axis_bank.png', fit: BoxFit.contain),
    );
  }
}

class _CibilGaugeBadge extends StatelessWidget {
  const _CibilGaugeBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF1A1A1A),
      ),
      alignment: Alignment.center,
      child: CustomPaint(
        size: const Size(24, 18),
        painter: const _GaugeArcPainter(),
      ),
    );
  }
}

class _GaugeArcPainter extends CustomPainter {
  const _GaugeArcPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.78);
    final radius = size.width * 0.42;
    const stroke = 3.2;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      math.pi,
      1.0,
      false,
      basePaint..color = const Color(0xFFEA4335),
    );
    canvas.drawArc(
      rect,
      math.pi + 1.05,
      1.0,
      false,
      basePaint..color = const Color(0xFFFBBC04),
    );
    canvas.drawArc(
      rect,
      math.pi + 2.1,
      1.04,
      false,
      basePaint..color = const Color(0xFF34A853),
    );

    // Needle pointing near excellent
    canvas.drawLine(
      center,
      Offset(center.dx + 6, center.dy - 6),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(center, 1.8, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CreditOfferCard extends StatelessWidget {
  const _CreditOfferCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onApply,
    this.badgeText,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onApply;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MoneyColors.cardSurface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onApply,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 162,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: MoneyColors.borderLight,
                        width: 0.9,
                      ),
                    ),
                    child: Icon(icon, size: 17, color: iconColor),
                  ),
                  const Spacer(),
                  if (badgeText != null)
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: MoneyColors.badgeGreenBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          badgeText!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: MoneyColors.badgeGreenText,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: MoneyColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.3,
                  color: MoneyColors.textSecondary,
                ),
              ),
              const Spacer(),
              const Text(
                'Apply',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: MoneyColors.primaryBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
