import 'package:flutter/material.dart';

import '../chat_screen/chat_screen.dart';
import '../payment_flow/payment_details_screen.dart';
import '../shared/demo_alert.dart';
import '../transaction_history/transaction_history_screen.dart';
import 'check_balance_screen.dart';
import 'money_colors.dart';
import 'money_models.dart';
import 'widgets/accounts_and_credit_section.dart';
import 'widgets/money_header.dart';
import 'widgets/transaction_history_section.dart';

/// Money tab screen matching the uploaded Figma design.
class MoneyScreen extends StatefulWidget {
  const MoneyScreen({super.key});

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen> {
  final Set<String> _revealedBalances = {};

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  Future<void> _toggleBalance(BankAccountItem account) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (context) => CheckBalancePinScreen(account: account),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: MoneyColors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MoneyHeader(onMenuSelected: (value) => _showMessage('$value')),
            const SizedBox(height: 12),
            AccountsAndCreditSection(
              accounts: MoneyDummyData.accounts,
              revealedBalances: _revealedBalances,
              onToggleBalance: _toggleBalance,
              onCibilTap: () => _showMessage('CIBIL report (791 Excellent)'),
              onCreditTap: (product) => _showMessage('Apply $product'),
            ),
            const SizedBox(height: 26),
            TransactionHistorySection(
              transactions: buildTransactionsFromChatSeeds().take(5).toList(),
              onSeeAllTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const TransactionHistoryScreen(),
                  ),
                );
              },
              onTransactionTap: (tx) {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => PaymentDetailsScreen(
                      title: tx.isIncoming
                          ? 'From ${tx.name}'
                          : 'To ${tx.name}',
                      amount: tx.amount.replaceAll('+ ', ''),
                      dateText: '${tx.date} 2026',
                      isFailed: tx.isFailed,
                      avatarColor: tx.bgColor ?? tx.photoColors?.first,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
