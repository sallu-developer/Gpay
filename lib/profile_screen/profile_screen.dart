import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../home/referrals_screen.dart';
import '../qr_screen/my_qr_screen.dart';
import '../rewards_screen/rewards_screen.dart';
import '../shared/demo_alert.dart';
import 'profile_colors.dart';
import 'profile_models.dart';
import 'widgets/payment_methods_card.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_list.dart';

/// Profile ("You") screen matching the uploaded Figma UI kit design.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showMessage(BuildContext context, String message) {
    showDemoAlert(context, message);
  }

  Future<void> _copyUpiId(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: ProfileDummyData.upiId));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Copied UPI ID: ${ProfileDummyData.upiId}'),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }

  void _openMyQrScreen(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const MyQrScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: ProfileColors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            ProfileHeader(
              name: ProfileDummyData.userName,
              upiId: ProfileDummyData.upiId,
              phoneNumber: ProfileDummyData.phoneNumber,
              onMenuSelected: (value) => _showMessage(context, '$value'),
              onCopyUpi: () => _copyUpiId(context),
              onQrAvatarTap: () => _openMyQrScreen(context),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _StatPillCard(
                      background: ProfileColors.rewardWarmBg,
                      accentColor: ProfileColors.rewardWarmText,
                      icon: Icons.emoji_events_outlined,
                      title: ProfileDummyData.rewardsAmount,
                      subtitle: 'Rewards earned',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const RewardsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatPillCard(
                      background: ProfileColors.referralAquaBg,
                      accentColor: ProfileColors.referralAquaText,
                      icon: Icons.groups_outlined,
                      title: ProfileDummyData.referralAmount,
                      subtitle: 'Refer & earn',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const ReferralsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PaymentMethodsCard(
              bankSubtitle: ProfileDummyData.bankAccountsCount,
              upiLiteBalance: ProfileDummyData.upiLiteBalance,
              onHeaderTap: () =>
                  _showMessage(context, 'Set up payment methods'),
              onBankTap: () => _showMessage(context, 'Bank account (1)'),
              onRupayTap: () => _showMessage(context, 'Add RuPay credit card'),
              onUpiLiteTap: () => _showMessage(context, 'UPI Lite balance'),
            ),
            const SizedBox(height: 12),
            ProfileMenuList(
              items: ProfileDummyData.menuItems,
              onItemTap: (item) {
                if (item.title == 'Your QR code') {
                  _openMyQrScreen(context);
                } else {
                  _showMessage(context, '${item.title}');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatPillCard extends StatelessWidget {
  const _StatPillCard({
    required this.background,
    required this.accentColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Color background;
  final Color accentColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 24, color: accentColor),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: ProfileColors.textPrimary,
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
