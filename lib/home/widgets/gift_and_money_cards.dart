import 'package:flutter/material.dart';

import '../home_colors.dart';
import '../home_models.dart';

/// "Gift cards & more", "Offers & rewards", "Manage your money", and footer action rows.
class HomeLowerSections extends StatelessWidget {
  const HomeLowerSections({
    super.key,
    required this.offers,
    required this.onItemTap,
  });

  final List<OfferShortcutItem> offers;
  final ValueChanged<String> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGiftCardsSection(),
        const SizedBox(height: 26),
        _buildOffersSection(),
        const SizedBox(height: 26),
        _buildManageMoneySection(),
        const SizedBox(height: 18),
        _buildActionRows(),
      ],
    );
  }

  Widget _buildGiftCardsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gift cards & more',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppHomeColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _PromoInfoCard(
                  icon: Icons.subscriptions_outlined,
                  title: 'Subscriptions',
                  subtitle: 'Buy plans from leading OTT platforms',
                  footer: Row(
                    children: [
                      _miniDot(const Color(0xFF0072FF), '★'),
                      const SizedBox(width: 2),
                      _miniDot(Colors.black, 'HBO', fontSize: 6),
                      const SizedBox(width: 2),
                      _miniDot(const Color(0xFFE50914), 'N'),
                    ],
                  ),
                  onTap: () => onItemTap('Subscriptions'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PromoInfoCard(
                  icon: Icons.card_giftcard_outlined,
                  title: 'Gift cards',
                  subtitle: 'Get 30% cashback on HBO',
                  footer: _miniDot(Colors.black, 'HBO', fontSize: 6),
                  onTap: () => onItemTap('Gift cards'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOffersSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Offers & rewards',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppHomeColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: offers
                .map(
                  (offer) => Padding(
                    padding: const EdgeInsets.only(right: 26),
                    child: InkWell(
                      onTap: () => onItemTap(offer.label),
                      borderRadius: BorderRadius.circular(14),
                      child: Column(
                        children: [
                          SizedBox(
                            width: 56,
                            height: 56,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: offer.bgGradient,
                                    ),
                                  ),
                                  child: Icon(
                                    offer.icon,
                                    color: Colors.white,
                                    size: 27,
                                  ),
                                ),
                                if (offer.hasDot)
                                  Positioned(
                                    right: 2,
                                    top: 2,
                                    child: Container(
                                      width: 11,
                                      height: 11,
                                      decoration: BoxDecoration(
                                        color: AppHomeColors.primaryBlue,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            offer.label,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: AppHomeColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          Material(
            color: AppHomeColors.cardSurface,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => onItemTap('Invite & earn'),
              child: Stack(
                children: [
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CustomPaint(
                      size: const Size(120, 62),
                      painter: const _InviteCardAccentPainter(),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 100, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New welcome back offer',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppHomeColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Earn ₹50 when you welcome friends back to Pay',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.35,
                            color: AppHomeColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Invite & earn',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManageMoneySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manage your money',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppHomeColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _MoneyProductCard(
                  icon: Icons.account_balance_outlined,
                  title: 'Personal loan',
                  subtitle: 'Up to 10 lakh, instant approval',
                  cta: 'Apply now',
                  onTap: () => onItemTap('Personal loan'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MoneyProductCard(
                  icon: Icons.credit_card_outlined,
                  badgeText: '₹0 joining fee',
                  title: 'Credit card',
                  subtitle: 'Save up to ₹12,000 yearly',
                  cta: 'Apply now',
                  onTap: () => onItemTap('Credit card'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionRows() {
    return Column(
      children: [
        _ActionRow(
          icon: Icons.speed_outlined,
          label: 'Check your CIBIL score for free',
          onTap: () => onItemTap('Check CIBIL score'),
        ),
        _ActionRow(
          icon: Icons.history_rounded,
          label: 'See transaction history',
          onTap: () => onItemTap('Transaction history'),
        ),
        _ActionRow(
          icon: Icons.account_balance_outlined,
          label: 'Check bank balance',
          onTap: () => onItemTap('Check bank balance'),
        ),
      ],
    );
  }

  static Widget _miniDot(Color bg, String label, {double fontSize = 9}) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _PromoInfoCard extends StatelessWidget {
  const _PromoInfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.footer,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget footer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppHomeColors.cardSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 152,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEAF0F8)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 22, color: AppHomeColors.primaryBlue),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: AppHomeColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.3,
                  color: AppHomeColors.textSecondary,
                ),
              ),
              const Spacer(),
              footer,
            ],
          ),
        ),
      ),
    );
  }
}

class _MoneyProductCard extends StatelessWidget {
  const _MoneyProductCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.onTap,
    this.badgeText,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String cta;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppHomeColors.cardSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 162,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEAF0F8)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 22, color: AppHomeColors.primaryBlue),
                  const Spacer(),
                  if (badgeText != null)
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppHomeColors.badgeGreenBg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          badgeText!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.badgeGreenText,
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
                  fontWeight: FontWeight.w600,
                  color: AppHomeColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.3,
                  color: AppHomeColors.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                cta,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppHomeColors.primaryBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Icon(icon, size: 22, color: AppHomeColors.primaryBlue),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppHomeColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: AppHomeColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _InviteCardAccentPainter extends CustomPainter {
  const _InviteCardAccentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final hill = Path()
      ..moveTo(0, h)
      ..lineTo(w * 0.35, h * 0.56)
      ..lineTo(w, h * 0.56)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(hill, Paint()..color = const Color(0xFF0E6BA8));

    // Tiny waving characters
    canvas.drawCircle(
      Offset(w * 0.56, h * 0.48),
      5,
      Paint()..color = const Color(0xFFE0A37A),
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.52, h * 0.54, 10, 14),
      Paint()..color = const Color(0xFFF7C948),
    );
    canvas.drawCircle(
      Offset(w * 0.80, h * 0.42),
      5,
      Paint()..color = const Color(0xFF8D5524),
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.76, h * 0.48, 10, 16),
      Paint()..color = const Color(0xFFEA4335),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
