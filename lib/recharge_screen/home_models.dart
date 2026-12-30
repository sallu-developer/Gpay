import 'package:flutter/material.dart';

/// Represents a promotional card shown in the top carousel.
class PromoBannerItem {
  const PromoBannerItem({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.isPrimarySkyTheme,
    this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String ctaLabel;
  final bool isPrimarySkyTheme;

  /// Optional asset path if you want to replace the built-in illustration.
  final String? imageAsset;
}

/// Represents a row inside "Your checklist".
class ChecklistItem {
  const ChecklistItem({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.avatarType,
    this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String detail;
  final ChecklistAvatarType avatarType;

  /// Optional asset path to show a real photo/logo later.
  final String? imageAsset;
}

enum ChecklistAvatarType { contactPhoto, telecomBadge, playBadge }

/// Represents a tile in the 3x3 "Payment categories" grid.
class PaymentCategoryItem {
  const PaymentCategoryItem({
    required this.label,
    required this.icon,
    this.usePlayTriangle = false,
  });

  final String label;
  final IconData icon;
  final bool usePlayTriangle;
}

/// Represents a circular brand item inside "Suggestions for you".
class SuggestionItem {
  const SuggestionItem({
    required this.label,
    required this.brandStyle,
    this.imageAsset,
  });

  final String label;
  final SuggestionBrandStyle brandStyle;

  /// Optional asset path to swap in a real brand image later.
  final String? imageAsset;
}

enum SuggestionBrandStyle { streamingGradient, telecomRed, videoBadge, bankOrange }

/// Sample dummy data mirroring the Figma Home Screen layout.
abstract final class HomeDummyData {
  static const List<PromoBannerItem> banners = [
    PromoBannerItem(
      title: 'Recharge smarter',
      subtitle: 'Unlock ₹0 platform fee\nafter your first recharge',
      ctaLabel: 'Recharge now',
      isPrimarySkyTheme: true,
    ),
    PromoBannerItem(
      title: 'Never miss a bill',
      subtitle: 'Set up quick reminders for\nelectricity, DTH & broadband',
      ctaLabel: 'Explore bills',
      isPrimarySkyTheme: false,
    ),
  ];

  static const List<ChecklistItem> checklist = [
    ChecklistItem(
      title: 'Mom',
      subtitle: 'Mobile recharge',
      detail: '+91 88765 76577',
      avatarType: ChecklistAvatarType.contactPhoto,
    ),
    ChecklistItem(
      title: 'Airtel Prepaid8723',
      subtitle: 'Mobile recharge',
      detail: '+91 98553 23387',
      avatarType: ChecklistAvatarType.telecomBadge,
    ),
    ChecklistItem(
      title: 'alexmercer18@gmail.com',
      subtitle: 'Google Play',
      detail: 'Recharge Play Store now',
      avatarType: ChecklistAvatarType.playBadge,
    ),
  ];

  static const List<PaymentCategoryItem> categories = [
    PaymentCategoryItem(
      label: 'Mobile\nrecharge',
      icon: Icons.mobile_friendly_outlined,
    ),
    PaymentCategoryItem(
      label: 'Electricity',
      icon: Icons.lightbulb_outline,
    ),
    PaymentCategoryItem(
      label: 'DTH / Cable\nTV',
      icon: Icons.tv_outlined,
    ),
    PaymentCategoryItem(
      label: 'FASTag\nrecharge',
      icon: Icons.directions_car_outlined,
    ),
    PaymentCategoryItem(
      label: 'Google play',
      icon: Icons.play_arrow_rounded,
      usePlayTriangle: true,
    ),
    PaymentCategoryItem(
      label: 'Credit cards',
      icon: Icons.credit_card_outlined,
    ),
    PaymentCategoryItem(
      label: 'Gas cylinder\nbooking',
      icon: Icons.propane_tank_outlined,
    ),
    PaymentCategoryItem(
      label: 'Broadband /\nLandline',
      icon: Icons.router_outlined,
    ),
    PaymentCategoryItem(
      label: 'Postpaid\nmobile',
      icon: Icons.currency_rupee_rounded,
    ),
  ];

  static const List<SuggestionItem> suggestions = [
    SuggestionItem(
      label: 'JioHotstar',
      brandStyle: SuggestionBrandStyle.streamingGradient,
    ),
    SuggestionItem(
      label: 'Vi',
      brandStyle: SuggestionBrandStyle.telecomRed,
    ),
    SuggestionItem(
      label: 'YouTube\nPremium',
      brandStyle: SuggestionBrandStyle.videoBadge,
    ),
    SuggestionItem(
      label: 'Axis Bank',
      brandStyle: SuggestionBrandStyle.bankOrange,
      imageAsset: 'assets/images/axis_bank.png',
    ),
  ];
}
