import 'package:flutter/material.dart';

/// Model for a person or action row in the "Pay anyone" screen.
class PayContactItem {
  const PayContactItem({
    required this.name,
    required this.subtitle,
    this.initial,
    this.bgColor,
    this.icon,
    this.photoColors,
    this.opensSelfTransfer = false,
    this.imageAsset,
  });

  final String name;
  final String subtitle;
  final String? initial;
  final Color? bgColor;
  final IconData? icon;
  final List<Color>? photoColors;
  final bool opensSelfTransfer;

  /// Optional asset path to swap in a real profile photo later.
  final String? imageAsset;
}

/// Dummy contacts mirroring the uploaded "Pay anyone" screen design.
abstract final class PayAnyoneDummyData {
  static const List<PayContactItem> recent = [
    PayContactItem(
      name: 'Adrian Cole',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF8D6E63), Color(0xFF4E342E)],
    ),
    PayContactItem(
      name: 'James Vaccaro',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF546E7A), Color(0xFF263238)],
    ),
  ];

  static const List<PayContactItem> allPeople = [
    PayContactItem(
      name: 'Self transfer',
      subtitle: 'Transfer money between your accounts',
      bgColor: Color(0xFFE3EDFE),
      icon: Icons.switch_account_outlined,
      opensSelfTransfer: true,
    ),
    PayContactItem(
      name: 'Split expense',
      subtitle: 'Share expenses with a group',
      bgColor: Color(0xFFE3EDFE),
      icon: Icons.group_add_outlined,
    ),
    PayContactItem(
      name: 'Alice Morgan',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF90A4AE), Color(0xFF455A64)],
    ),
    PayContactItem(
      name: 'Caleb Turner',
      subtitle: 'Mobile recharge',
      initial: 'C',
      bgColor: Color(0xFFC2185B),
    ),
    PayContactItem(
      name: 'Claire Benson',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF5D4037), Color(0xFF212121)],
    ),
    PayContactItem(
      name: 'Daniel Harris',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF78909C), Color(0xFF37474F)],
    ),
    PayContactItem(
      name: 'Diana Collin',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF7986CB), Color(0xFF3949AB)],
    ),
    PayContactItem(
      name: 'Gavin Brooks',
      subtitle: 'Mobile recharge',
      initial: 'G',
      bgColor: Color(0xFF5C6BC0),
    ),
    PayContactItem(
      name: 'Henry Dalton',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF6D4C41), Color(0xFF3E2723)],
    ),
    PayContactItem(
      name: 'Hannah Reid',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF8D6E63), Color(0xFF5D4037)],
    ),
    PayContactItem(
      name: 'Kevin Parker',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF424242), Color(0xFF1C1C1C)],
    ),
  ];
}
