import 'package:flutter/material.dart';

import '../rewards_screen/redeem_offer_screen.dart';
import 'home_colors.dart';

/// Exclusive Offers screen matching the uploaded pastel banner + card layout.
/// Uses custom Pay branding and clear sample-offer labeling.
class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  void _openOfferDetail(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const RedeemOfferScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _OffersHeaderBanner(
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text(
                  'Exclusive offers',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: AppHomeColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 16),
                _ExclusiveOfferCard(
                  badgeText: 'Pay',
                  badgeIcon: Icons.account_balance_wallet_rounded,
                  badgeColor: const Color(0xFF0B57D0),
                  title: 'Unlock flat ₹1000 cashback on personal loan disb...',
                  cta: 'Apply now',
                  artBg: const Color(0xFFD9EEFF),
                  artIcon: Icons.account_balance_rounded,
                  artAccent: const Color(0xFFF9AB00),
                  onTap: () => _openOfferDetail(context),
                ),
                const SizedBox(height: 14),
                _ExclusiveOfferCard(
                  badgeText: 'Pay Store',
                  badgeIcon: Icons.play_arrow_rounded,
                  badgeColor: const Color(0xFF34A853),
                  title: 'Get 20% cashback on your 1st recharge payment',
                  cta: 'Claim now',
                  artBg: const Color(0xFFDCF2FF),
                  artIcon: Icons.videogame_asset_rounded,
                  artAccent: const Color(0xFF1A73E8),
                  onTap: () => _openOfferDetail(context),
                ),
                const SizedBox(height: 14),
                _ExclusiveOfferCard(
                  badgeText: 'Pay',
                  badgeIcon: Icons.speed_rounded,
                  badgeColor: const Color(0xFF0B57D0),
                  title: 'Flat ₹10 cashback on CIBIL check',
                  cta: 'Check for free',
                  artBg: const Color(0xFFD6EEFF),
                  artIcon: Icons.speed_rounded,
                  artAccent: const Color(0xFFEA4335),
                  onTap: () => _openOfferDetail(context),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    '',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                      color: AppHomeColors.textSecondary,
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _OffersHeaderBanner extends StatelessWidget {
  const _OffersHeaderBanner({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFBF7FF), Color(0xFFEAD9FF)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 138,
          child: Stack(
            children: [
              // Subtle decorative confetti / vouchers
              Positioned(
                left: 14,
                bottom: 0,
                child: Container(
                  width: 56,
                  height: 46,
                  decoration: const BoxDecoration(
                    color: Color(0xFFA855F7),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(6),
                    ),
                  ),
                  child: const Icon(
                    Icons.card_giftcard_rounded,
                    color: Colors.white54,
                    size: 28,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                bottom: 36,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFBC02D),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                left: 88,
                top: 32,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  size: 26,
                  color: const Color(0xFF9333EA).withValues(alpha: 0.35),
                ),
              ),
              Positioned(
                right: 120,
                bottom: 24,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  size: 22,
                  color: const Color(0xFFEC4899).withValues(alpha: 0.45),
                ),
              ),
              // Right coupon gift box illustration
              Positioned(
                right: 18,
                bottom: 0,
                child: SizedBox(
                  width: 112,
                  height: 92,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Positioned(
                        left: 10,
                        top: 8,
                        child: Transform.rotate(
                          angle: -0.18,
                          child: Container(
                            width: 34,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFF9333EA),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.star_rounded,
                              color: Colors.white54,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 36,
                        top: 0,
                        child: Container(
                          width: 38,
                          height: 54,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Icon(
                            Icons.percent_rounded,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Transform.rotate(
                          angle: 0.16,
                          child: Container(
                            width: 34,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFBC02D),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.star_rounded,
                              color: Color(0xFF9A6700),
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 104,
                        height: 46,
                        decoration: const BoxDecoration(
                          color: Color(0xFFA855F7),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                        child: Center(
                          child: Container(
                            width: 16,
                            height: 46,
                            color: const Color(0xFF9333EA),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // AppBar controls
              Positioned(
                top: 4,
                left: 4,
                right: 4,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onBack,
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        color: AppHomeColors.textPrimary,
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

class _ExclusiveOfferCard extends StatelessWidget {
  const _ExclusiveOfferCard({
    required this.badgeText,
    required this.badgeIcon,
    required this.badgeColor,
    required this.title,
    required this.cta,
    required this.artBg,
    required this.artIcon,
    required this.artAccent,
    required this.onTap,
  });

  final String badgeText;
  final IconData badgeIcon;
  final Color badgeColor;
  final String title;
  final String cta;
  final Color artBg;
  final IconData artIcon;
  final Color artAccent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF3F6FB),
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 174,
          child: Stack(
            children: [
              // Right circular illustration badge
              Positioned(
                right: -18,
                bottom: -14,
                child: Container(
                  width: 162,
                  height: 162,
                  decoration: BoxDecoration(
                    color: artBg,
                    shape: BoxShape.circle,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 72,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF444746),
                            width: 2.2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: artBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(artIcon, color: badgeColor, size: 26),
                        ),
                      ),
                      Positioned(
                        left: 24,
                        top: 26,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: artAccent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.currency_rupee_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 26,
                        top: 40,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: artAccent,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Left text content
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 136, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(badgeIcon, size: 17, color: badgeColor),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            badgeText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: AppHomeColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.28,
                        fontWeight: FontWeight.w500,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      cta,
                      style: const TextStyle(
                        fontSize: 14,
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
    );
  }
}
