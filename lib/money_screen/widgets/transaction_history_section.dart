import 'package:flutter/material.dart';

import '../money_colors.dart';
import '../money_models.dart';

/// "Transaction history" section with avatars, dates, and incoming/outgoing amounts.
class TransactionHistorySection extends StatelessWidget {
  const TransactionHistorySection({
    super.key,
    required this.transactions,
    required this.onSeeAllTap,
    required this.onTransactionTap,
  });

  final List<TransactionItem> transactions;
  final VoidCallback onSeeAllTap;
  final ValueChanged<TransactionItem> onTransactionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Transaction history',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: MoneyColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              InkWell(
                onTap: onSeeAllTap,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'See all',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: MoneyColors.primaryBlue,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: MoneyColors.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ...transactions.map(
          (tx) => InkWell(
            onTap: () => onTransactionTap(tx),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
              child: Row(
                children: [
                  _TransactionAvatar(item: tx),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tx.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w500,
                            color: MoneyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tx.isFailed
                              ? '${tx.date} • Failed'
                              : tx.date,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: tx.isFailed
                                ? const Color(0xFFB3261E)
                                : MoneyColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    tx.amount,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: tx.isFailed
                          ? const Color(0xFFB3261E)
                          : (tx.isIncoming
                                ? MoneyColors.positiveTeal
                                : MoneyColors.textPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TransactionAvatar extends StatelessWidget {
  const _TransactionAvatar({required this.item});

  final TransactionItem item;

  @override
  Widget build(BuildContext context) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 20,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    if (item.initial != null) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: item.bgColor ?? MoneyColors.primaryBlue,
        ),
        alignment: Alignment.center,
        child: Text(
          item.initial!,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      );
    }

    final colors = item.photoColors ?? const [Color(0xFF607D8B), Color(0xFF37474F)];
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: const Icon(
        Icons.person,
        size: 23,
        color: Color(0xFFECEFF1),
      ),
    );
  }
}
