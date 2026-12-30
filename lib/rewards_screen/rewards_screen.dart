import 'package:flutter/material.dart';

import 'redeem_offer_screen.dart';
import 'scratch_card_screen.dart';
import 'widgets/patterned_scratch_card.dart';

/// Polished Rewards hub matching Rewards.png (no awkward gaps, crisp shadows, patterned cards).
class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  final Set<String> _scratchedCards = {};

  Widget _buildScratchTile({
    required String id,
    required ScratchCardTheme theme,
    required String rewardAmount,
    required String badgeText,
  }) {
    final isRevealed = _scratchedCards.contains(id);
    return GestureDetector(
      onTap: () => ScratchCardScreen.show(
        context,
        theme: theme,
        rewardAmount: rewardAmount,
        initiallyRevealed: isRevealed,
        onRevealed: () {
          if (mounted && !_scratchedCards.contains(id)) {
            setState(() => _scratchedCards.add(id));
          }
        },
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        layoutBuilder: (currentChild, previousChildren) => Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [
            ...previousChildren,
            ?currentChild,
          ],
        ),
        child: isRevealed
            ? Container(
                key: ValueKey('revealed_$id'),
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE6EAF2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFF4CC),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.celebration_rounded,
                        size: 24,
                        color: Color(0xFFF59E0B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rewardAmount,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F0FE),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        ' Cashback',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0B57D0),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : PatternedScratchCard(
                key: ValueKey('covered_$id'),
                theme: theme,
                badgeText: badgeText,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildScenicHeader(context, topPadding),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 12, bottom: 28),
              children: [
                SizedBox(
                  height: 52,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: const [
                      _MilestoneChip(done: true),
                      _MilestoneChip(done: true),
                      _MilestoneChip(label: '78', active: true),
                      _MilestoneChip(label: '79', active: true),
                      _MilestoneChip(label: '80', active: true, selected: true),
                      _MilestoneChip(label: '81'),
                      _MilestoneChip(label: '82'),
                      _MilestoneChip(label: '83'),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _FeaturedOfferCard(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const RedeemOfferScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Your rewards',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    primary: false,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 1.06,
                    children: [
                      _buildScratchTile(
                        id: 'card_25',
                        theme: ScratchCardTheme.blue,
                        rewardAmount: '₹25',
                        badgeText: 'New',
                      ),
                      _OfferRewardTile(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const RedeemOfferScreen(),
                            ),
                          );
                        },
                      ),
                      _buildScratchTile(
                        id: 'card_40',
                        theme: ScratchCardTheme.orange,
                        rewardAmount: '₹40',
                        badgeText: '14h left',
                      ),
                      _buildScratchTile(
                        id: 'card_15',
                        theme: ScratchCardTheme.blue,
                        rewardAmount: '₹15',
                        badgeText: 'New',
                      ),
                      _OfferRewardTile(
                        amountText: '₹10 - ₹50',
                        subtitle: 'Cashback at Zomato',
                        accentColor: const Color(0xFFE23744),
                        icon: Icons.fastfood_rounded,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const RedeemOfferScreen(),
                            ),
                          );
                        },
                      ),
                      _buildScratchTile(
                        id: 'card_60',
                        theme: ScratchCardTheme.orange,
                        rewardAmount: '₹60',
                        badgeText: '2d left',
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

  Widget _buildScenicHeader(BuildContext context, double topPadding) {
    return SizedBox(
      height: topPadding + 78,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(painter: _RewardsBannerPainter()),
          Padding(
            padding: EdgeInsets.fromLTRB(4, topPadding + 6, 8, 12),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const Expanded(
                  child: Text(
                    '₹ 120.90 total rewards',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                ),
                const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardsBannerPainter extends CustomPainter {
  const _RewardsBannerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFCDE9F8), Color(0xFFE5F4E1)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // Floating tilted decorative cards matching Rewards.png header
    canvas.save();
    canvas.translate(w * 0.72, h * 0.74);
    canvas.rotate(-0.22);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 42, height: 34),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFF5A623).withValues(alpha: 0.78),
    );
    canvas.restore();

    canvas.save();
    canvas.translate(w * 0.84, h * 0.78);
    canvas.rotate(0.24);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 42, height: 34),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFF2D88A6).withValues(alpha: 0.72),
    );
    canvas.restore();

    // Rolling soft green hills
    final hill = Path()
      ..moveTo(0, h * 0.84)
      ..quadraticBezierTo(w * 0.30, h * 0.62, w * 0.62, h * 0.82)
      ..quadraticBezierTo(w * 0.85, h * 0.66, w, h * 0.80)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      hill,
      Paint()..color = const Color(0xFF8CC482).withValues(alpha: 0.75),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MilestoneChip extends StatelessWidget {
  const _MilestoneChip({
    this.label,
    this.done = false,
    this.active = false,
    this.selected = false,
  });

  final String? label;
  final bool done;
  final bool active;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final badge = done
        ? Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFF1E8E3E),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1E8E3E).withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 18,
            ),
          )
        : Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: active ? const Color(0xFF1A73E8) : const Color(0xFFF3F5F8),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: active
                    ? const Color(0xFF1A73E8)
                    : const Color(0xFFDADCE0),
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF1A73E8).withValues(alpha: 0.28),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Text(
              label ?? '',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : const Color(0xFF5F6368),
              ),
            ),
          );

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          badge,
          if (selected)
            const Icon(
              Icons.arrow_drop_down_rounded,
              size: 16,
              color: Color(0xFF1A73E8),
            ),
        ],
      ),
    );
  }
}

class _FeaturedOfferCard extends StatelessWidget {
  const _FeaturedOfferCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEDF0F5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 150,
            child: Row(
              children: [
                Container(
                  width: 122,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF4CA1E8),
                        Color(0xFFB3DBF7),
                        Color(0xFFFF6D2E),
                      ],
                      stops: [0.0, 0.56, 1.0],
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.flight_takeoff_rounded,
                        size: 52,
                        color: Colors.white,
                      ),
                      Positioned(
                        bottom: 14,
                        right: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Text(
                            'go',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFFF6D2E),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: Color(0xFFFF6D2E),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'go',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Goibibo',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1F1F1F),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Get 15% off',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1F1F1F),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Max ₹1,200 discount on first domestic flight',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.3,
                            color: Color(0xFF5F6368),
                          ),
                        ),
                        const Spacer(),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Get now',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0B57D0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OfferRewardTile extends StatelessWidget {
  const _OfferRewardTile({
    required this.onTap,
    this.amountText = '₹5 - ₹100',
    this.subtitle = 'Cashback at Flipkart',
    this.accentColor = const Color(0xFF0B57D0),
    this.icon = Icons.confirmation_number_outlined,
  });

  final VoidCallback onTap;
  final String amountText;
  final String subtitle;
  final Color accentColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1C1E),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF3F8FF), Color(0xFFD6E8FF)],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'PD',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF0B57D0),
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: accentColor.withValues(alpha: 0.18),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(icon, size: 30, color: accentColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      amountText,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Colors.white70,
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
