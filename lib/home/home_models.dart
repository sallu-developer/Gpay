import 'package:flutter/material.dart';

/// Item for the 4 main quick action buttons under the hero banner.
class QuickActionItem {
  const QuickActionItem({
    required this.label,
    required this.icon,
    this.opensRecharge = false,
  });

  final String label;
  final IconData icon;
  final bool opensRecharge;
}

/// Pill chip shown in the horizontal strip below quick actions.
class MiniFeatureChip {
  const MiniFeatureChip({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
}

/// Contact / merchant avatar item used in People and Businesses grids.
class AvatarPersonItem {
  const AvatarPersonItem({
    required this.name,
    this.initial,
    this.bgColor,
    this.icon,
    this.isMore = false,
    this.isPhotoPlaceholder = false,
    this.photoColors,
    this.imageAsset,
    this.brandKey,
    this.url,
  });

  final String name;
  final String? initial;
  final Color? bgColor;
  final IconData? icon;
  final bool isMore;
  final bool isPhotoPlaceholder;
  final List<Color>? photoColors;

  /// Optional asset path to plug in a real profile photo later.
  final String? imageAsset;

  /// Optional stylized brand badge key (for Businesses).
  final String? brandKey;

  /// Optional external HTTPS URL to open in browser when tapped.
  final String? url;
}

/// Brand item for the first row of "Bills & recharges".
class BrandBillItem {
  const BrandBillItem({
    required this.name,
    required this.brandKey,
    this.imageAsset,
    this.url,
  });

  final String name;
  final String brandKey;
  final String? imageAsset;
  final String? url;
}

/// Category shortcut for the second row of "Bills & recharges".
class BillShortcutItem {
  const BillShortcutItem({
    required this.label,
    required this.icon,
    this.opensRecharge = false,
  });

  final String label;
  final IconData icon;
  final bool opensRecharge;
}

/// Circular shortcut for "Offers & rewards".
class OfferShortcutItem {
  const OfferShortcutItem({
    required this.label,
    required this.icon,
    required this.bgGradient,
    this.hasDot = false,
  });

  final String label;
  final IconData icon;
  final List<Color> bgGradient;
  final bool hasDot;
}

/// Static dummy data mirroring the uploaded Home Screen design.
abstract final class AppHomeDummyData {
  static const List<QuickActionItem> quickActions = [
    QuickActionItem(
      label: 'Scan any\nQR code',
      icon: Icons.qr_code_scanner_rounded,
    ),
    QuickActionItem(
      label: 'Pay\nanyone',
      icon: Icons.send_to_mobile_outlined,
    ),
    QuickActionItem(
      label: 'Bank\ntransfer',
      icon: Icons.account_balance_outlined,
    ),
    QuickActionItem(
      label: 'Mobile\nrecharge',
      icon: Icons.mobile_friendly_outlined,
      opensRecharge: true,
    ),
  ];

  static const List<MiniFeatureChip> featureChips = [
    MiniFeatureChip(
      title: 'Bank balance',
      subtitle: 'Check',
      icon: Icons.account_balance_rounded,
      iconBg: Color(0xFFE8F0FE),
      iconColor: Color(0xFF0B57D0),
    ),
    MiniFeatureChip(
      title: 'Transactions',
      subtitle: 'See all',
      icon: Icons.history_rounded,
      iconBg: Color(0xFFE6F4EA),
      iconColor: Color(0xFF137333),
    ),
    MiniFeatureChip(
      title: 'Tap & Pay',
      subtitle: 'View cards',
      icon: Icons.contactless_rounded,
      iconBg: Color(0xFF0B57D0),
      iconColor: Colors.white,
    ),
    MiniFeatureChip(
      title: 'UPI Lite',
      subtitle: '₹200',
      icon: Icons.rocket_launch_rounded,
      iconBg: Color(0xFFE8F0FE),
      iconColor: Color(0xFF0B57D0),
    ),
    MiniFeatureChip(
      title: 'Rewards',
      subtitle: '₹400',
      icon: Icons.emoji_events_rounded,
      iconBg: Color(0xFFFFF3CD),
      iconColor: Color(0xFFF59E0B),
    ),
  ];

  static const List<AvatarPersonItem> people = [
    AvatarPersonItem(
      name: 'Self transfer',
      bgColor: Color(0xFFE8F0FE),
      icon: Icons.switch_account_outlined,
    ),
    AvatarPersonItem(
      name: 'Aarav',
      initial: 'A',
      bgColor: Color(0xFFC2185B),
    ),
    AvatarPersonItem(
      name: 'Priya Sharma',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF3E363F), Color(0xFF1A161B)],
    ),
    AvatarPersonItem(
      name: 'Rohan',
      initial: 'R',
      bgColor: Color(0xFF004D40),
    ),
    AvatarPersonItem(
      name: 'Neha Verma',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF607D8B), Color(0xFF2C3E50)],
    ),
    AvatarPersonItem(
      name: 'Vikram Singh',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF8D6E63), Color(0xFF4E342E)],
    ),
    AvatarPersonItem(
      name: 'Ananya',
      initial: 'A',
      bgColor: Color(0xFF5C6BC0),
    ),
    AvatarPersonItem(
      name: 'More',
      isMore: true,
    ),
  ];

  static const List<AvatarPersonItem> extraPeople = [
    AvatarPersonItem(
      name: 'Kabir Mehta',
      initial: 'K',
      bgColor: Color(0xFFEF6C00),
    ),
    AvatarPersonItem(
      name: 'Sneha Patel',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF7B1FA2), Color(0xFF4A148C)],
    ),
    AvatarPersonItem(
      name: 'Arjun Nair',
      initial: 'A',
      bgColor: Color(0xFF6A1B9A),
    ),
    AvatarPersonItem(
      name: 'Pooja Gupta',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF00838F), Color(0xFF004D40)],
    ),
    AvatarPersonItem(
      name: 'Rahul Joshi',
      initial: 'R',
      bgColor: Color(0xFF1565C0),
    ),
    AvatarPersonItem(
      name: 'Kavita Rao',
      initial: 'K',
      bgColor: Color(0xFF00838F),
    ),
    AvatarPersonItem(
      name: 'Siddharth',
      isPhotoPlaceholder: true,
      photoColors: [Color(0xFF5D4037), Color(0xFF3E2723)],
    ),
    AvatarPersonItem(
      name: 'Meera Iyer',
      initial: 'M',
      bgColor: Color(0xFF2E7D32),
    ),
  ];

  static const List<BrandBillItem> billBrands = [
    BrandBillItem(
      name: 'HBO',
      brandKey: 'hbo',
      url: 'https://www.hbo.com',
    ),
    BrandBillItem(
      name: 'Jio',
      brandKey: 'jio',
      url: 'https://www.jio.com',
    ),
    BrandBillItem(
      name: 'Netflix Pvt Ltd',
      brandKey: 'netflix',
      url: 'https://www.netflix.com',
    ),
    BrandBillItem(
      name: 'Amazon',
      brandKey: 'aws',
      url: 'https://www.amazon.in',
    ),
  ];

  static const List<BillShortcutItem> billShortcuts = [
    BillShortcutItem(
      label: 'Mobile\nrecharge',
      icon: Icons.mobile_friendly_outlined,
      opensRecharge: true,
    ),
    BillShortcutItem(
      label: 'DTH/Cable\nTV',
      icon: Icons.tv_outlined,
    ),
    BillShortcutItem(
      label: 'Electricity',
      icon: Icons.lightbulb_outline_rounded,
    ),
    BillShortcutItem(
      label: 'Credit cards',
      icon: Icons.credit_card_outlined,
    ),
  ];

  static const List<AvatarPersonItem> businesses = [
    AvatarPersonItem(
      name: 'Zomato',
      brandKey: 'zomato',
      url: 'https://www.zomato.com',
    ),
    AvatarPersonItem(
      name: 'Swiggy',
      brandKey: 'swiggy',
      url: 'https://www.swiggy.com',
    ),
    AvatarPersonItem(
      name: 'Flipkart',
      brandKey: 'flipkart',
      url: 'https://www.flipkart.com',
    ),
    AvatarPersonItem(
      name: 'More',
      isMore: true,
    ),
  ];

  static const List<AvatarPersonItem> extraBusinesses = [
    AvatarPersonItem(
      name: 'BigBasket',
      brandKey: 'bigbasket',
      url: 'https://www.bigbasket.com',
    ),
    AvatarPersonItem(
      name: 'Myntra',
      brandKey: 'myntra',
      url: 'https://www.myntra.com',
    ),
    AvatarPersonItem(
      name: 'Uber',
      brandKey: 'uber',
      url: 'https://www.uber.com/in/en/',
    ),
    AvatarPersonItem(
      name: 'Apollo',
      brandKey: 'apollo',
      url: 'https://www.apollopharmacy.in',
    ),
  ];

  static const List<OfferShortcutItem> offerShortcuts = [
    OfferShortcutItem(
      label: 'Rewards',
      icon: Icons.emoji_events_rounded,
      bgGradient: [Color(0xFFFFD54F), Color(0xFFF57C00)],
      hasDot: true,
    ),
    OfferShortcutItem(
      label: 'Offers',
      icon: Icons.local_offer_rounded,
      bgGradient: [Color(0xFFFF5252), Color(0xFFE91E63)],
    ),
    OfferShortcutItem(
      label: 'Referrals',
      icon: Icons.phonelink_ring_rounded,
      bgGradient: [Color(0xFF42A5F5), Color(0xFF1565C0)],
    ),
  ];
}
