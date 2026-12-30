import 'package:flutter/material.dart';

import '../chat_screen/chat_screen.dart';
import '../money_screen/money_models.dart';
import '../payment_flow/payment_details_screen.dart';

/// Full searchable/filterable transaction history screen synced with chat seeds.
class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final List<TransactionItem> _allTransactions;
  String _filter = 'All';
  String _monthFilter = 'All';
  String _query = '';

  static const List<({String code, String label})> _monthOptions = [
    (code: 'All', label: 'All months'),
    (code: 'Dec', label: 'Dec'),
    (code: 'Nov', label: 'Nov'),
    (code: 'Oct', label: 'Oct'),
    (code: 'Sep', label: 'Sep'),
  ];

  @override
  void initState() {
    super.initState();
    _allTransactions = buildTransactionsFromChatSeeds();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _monthCodeOf(TransactionItem tx) {
    final parts = tx.date.trim().split(' ');
    return parts.length >= 2 ? parts[1] : '';
  }

  String _monthHeaderFor(String code) {
    return switch (code.toLowerCase()) {
      'dec' => 'December 2026',
      'nov' => 'November 2026',
      'oct' => 'October 2026',
      'sep' => 'September 2026',
      _ => code,
    };
  }

  List<TransactionItem> get _filteredTransactions {
    final q = _query.trim().toLowerCase();
    return _allTransactions.where((tx) {
      final matchesFilter =
          _filter == 'All' ||
          (_filter == 'Received' && tx.isIncoming) ||
          (_filter == 'Paid' && !tx.isIncoming && !tx.isFailed) ||
          (_filter == 'Failed' && tx.isFailed);
      final matchesMonth =
          _monthFilter == 'All' ||
          _monthCodeOf(tx).toLowerCase() == _monthFilter.toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          tx.name.toLowerCase().contains(q) ||
          tx.date.toLowerCase().contains(q) ||
          (tx.failedReason?.toLowerCase().contains(q) ?? false);
      return matchesFilter && matchesMonth && matchesQuery;
    }).toList();
  }

  List<Object> _buildGroupedEntries(List<TransactionItem> items) {
    final entries = <Object>[];
    String? lastMonth;
    for (final tx in items) {
      final monthCode = _monthCodeOf(tx);
      if (monthCode != lastMonth) {
        entries.add(_monthHeaderFor(monthCode));
        lastMonth = monthCode;
      }
      entries.add(tx);
    }
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredTransactions;
    final groupedEntries = _buildGroupedEntries(list);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Transaction history',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F1F1F),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search transactions',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: const Color(0xFFF0F4F9),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ['All', 'Paid', 'Received', 'Failed']
                  .map(
                    (chip) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(chip),
                        selected: _filter == chip,
                        onSelected: (_) => setState(() => _filter = chip),
                        selectedColor: chip == 'Failed'
                            ? const Color(0xFFFCE8E6)
                            : const Color(0xFFC2E7FF),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: _monthOptions
                  .map(
                    (option) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(option.label),
                        selected: _monthFilter == option.code,
                        onSelected: (_) =>
                            setState(() => _monthFilter = option.code),
                        selectedColor: const Color(0xFFE8F0FE),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: groupedEntries.isEmpty
                ? const Center(
                    child: Text(
                      'No matching transactions.',
                      style: TextStyle(color: Color(0xFF5F6368)),
                    ),
                  )
                : ListView.builder(
                    itemCount: groupedEntries.length,
                    itemBuilder: (context, index) {
                      final entry = groupedEntries[index];
                      if (entry is String) {
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                          color: const Color(0xFFF6F8FC),
                          child: Text(
                            entry,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF444746),
                            ),
                          ),
                        );
                      }

                      final tx = entry as TransactionItem;
                      final avatarColor =
                          tx.bgColor ??
                          (tx.photoColors != null && tx.photoColors!.isNotEmpty
                              ? tx.photoColors!.first
                              : const Color(0xFF455A64));
                      final subtitleText = tx.isFailed
                          ? '${tx.date} • Failed (${tx.failedReason ?? ''})'
                          : '${tx.date}';
                      final amountColor = tx.isFailed
                          ? const Color(0xFFB3261E)
                          : (tx.isIncoming
                                ? const Color(0xFF0F8A7B)
                                : const Color(0xFF1F1F1F));

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: avatarColor,
                          child: tx.initial != null
                              ? Text(
                                  tx.initial!,
                                  style: const TextStyle(color: Colors.white),
                                )
                              : const Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text(
                          tx.name,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text(
                          subtitleText,
                          style: TextStyle(
                            color: tx.isFailed
                                ? const Color(0xFFB3261E)
                                : const Color(0xFF5F6368),
                          ),
                        ),
                        trailing: Text(
                          tx.amount,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: amountColor,
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => PaymentDetailsScreen(
                                title: tx.isIncoming
                                    ? 'From ${tx.name}'
                                    : 'To ${tx.name}',
                                amount: tx.amount.replaceAll('+ ', ''),
                                dateText: '${tx.date} 2026',
                                isFailed: tx.isFailed,
                                avatarColor: avatarColor,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
