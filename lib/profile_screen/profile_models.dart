import 'package:flutter/material.dart';

/// Data model for a row in the profile settings/options list.
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.title,
    required this.icon,
    this.subtitle,
    this.trailingText,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final String? trailingText;
}

/// Static dummy data mirroring the uploaded Profile ("You") screen.
abstract final class ProfileDummyData {
  static const String userName = 'Ankush Haribhau Dotre';
  static const String upiId = '••••ps-5@okaxis';
  static const String phoneNumber = '7022233008';
  static const String rewardsAmount = '₹120';
  static const String referralAmount = 'get ₹200';
  static const String bankAccountsCount = '1 account';
  static const String upiLiteBalance = 'Balance: ₹200';

  static const List<ProfileMenuItem> menuItems = [
    ProfileMenuItem(
      title: 'Pay with credit or debit cards',
      subtitle: 'Contactless payments, bills, and more',
      icon: Icons.credit_card_outlined,
      trailingText: 'Add',
    ),
    ProfileMenuItem(
      title: 'Your QR code',
      subtitle: 'Use to receive money from any UPI app',
      icon: Icons.qr_code_2_rounded,
    ),
    ProfileMenuItem(
      title: 'Autopay',
      subtitle: 'No pending requests',
      icon: Icons.autorenew_rounded,
    ),
    ProfileMenuItem(
      title: 'UPI Circle',
      subtitle: 'Help people you trust make UPI payments',
      icon: Icons.handshake_outlined,
    ),
    ProfileMenuItem(title: 'Settings', icon: Icons.settings_outlined),
    ProfileMenuItem(
      title: 'Manage account',
      icon: Icons.account_circle_outlined,
    ),
    ProfileMenuItem(title: 'Get help', icon: Icons.help_outline_rounded),
    ProfileMenuItem(
      title: 'Language',
      subtitle: 'English',
      icon: Icons.language_rounded,
    ),
  ];
}
