import 'package:flutter/material.dart';

/// Model for a linked bank account row.
class BankAccountItem {
  const BankAccountItem({
    required this.name,
    required this.maskedNumber,
    required this.accountType,
    required this.bankKey,
    required this.Balance,
  });

  final String name;
  final String maskedNumber;
  final String accountType;
  final String bankKey;
  final String Balance;
}

/// Model for a transaction history row.
class TransactionItem {
  const TransactionItem({
    required this.name,
    required this.date,
    required this.amount,
    this.isIncoming = false,
    this.isFailed = false,
    this.failedReason,
    this.initial,
    this.bgColor,
    this.photoColors,
    this.imageAsset,
  });

  final String name;
  final String date;
  final String amount;
  final bool isIncoming;
  final bool isFailed;
  final String? failedReason;
  final String? initial;
  final Color? bgColor;
  final List<Color>? photoColors;

  /// Optional asset path to show a real contact photo later.
  final String? imageAsset;
}

/// Static dummy data mirroring the uploaded Money screen design.
abstract final class MoneyDummyData {
  static const List<BankAccountItem> accounts = [
    BankAccountItem(
      name: 'Axis Bank',
      maskedNumber: '••••6490',
      accountType: 'Savings account',
      bankKey: 'axis',
      Balance: '₹4,00,010',
    ),
  ];

  static const String cibilScore = '791';
  static const String cibilStatus = 'Excellent';

  static const List<TransactionItem> transactions = [
    TransactionItem(
      name: 'Emerson Bator',
      date: '15 October',
      amount: '₹40',
      photoColors: [Color(0xFF455A64), Color(0xFF1E2A30)],
    ),
    TransactionItem(
      name: 'Kaylynn Press',
      date: '15 October',
      amount: '₹72',
      initial: 'K',
      bgColor: Color(0xFFC2185B),
    ),
    TransactionItem(
      name: 'Abram Dokidis',
      date: '12 October',
      amount: '₹450',
      photoColors: [Color(0xFF616161), Color(0xFF212121)],
    ),
    TransactionItem(
      name: 'Flipkart',
      date: '10 October',
      amount: '₹665',
      initial: 'F',
      bgColor: Color(0xFF5C6BC0),
    ),
    TransactionItem(
      name: 'Marley',
      date: '10 October',
      amount: '+ ₹1000',
      isIncoming: true,
      photoColors: [Color(0xFF8D6E63), Color(0xFF3E2723)],
    ),
  ];
}
