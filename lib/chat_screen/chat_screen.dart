import 'package:flutter/material.dart';

import '../home/home_models.dart';
import '../money_screen/money_models.dart';
import '../payment_flow/money_transfer_screen.dart';
import '../payment_flow/payment_details_screen.dart';
import '../rewards_screen/scratch_card_screen.dart';
import '../rewards_screen/widgets/patterned_scratch_card.dart';
import '../shared/demo_alert.dart';

class _ChatEntry {
  const _ChatEntry({
    this.isOutgoing = true,
    this.isPayment = false,
    this.isFailed = false,
    this.isScratchCard = false,
    this.isDateDivider = false,
    this.title = '',
    this.amount = '',
    this.subtitle = '',
    this.text = '',
    this.rewardTheme = ScratchCardTheme.blue,
    this.rewardAmount = '₹25',
  });

  final bool isOutgoing;
  final bool isPayment;
  final bool isFailed;
  final bool isScratchCard;
  final bool isDateDivider;
  final String title;
  final String amount;
  final String subtitle;
  final String text;
  final ScratchCardTheme rewardTheme;
  final String rewardAmount;
}

class _ContactThreadSeed {
  const _ContactThreadSeed({required this.phone, required this.entries});

  final String phone;
  final List<_ChatEntry> entries;
}

/// Generates distinct, contact-specific chat threads so every person feels unique.
_ContactThreadSeed _buildSeedForContact(String name) {
  final firstName = name.split(' ').first;
  final key = name.toLowerCase();

  if (key.contains('zaire')) {
    return _ContactThreadSeed(
      phone: '+91 98201 44312',
      entries: [
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          title: 'Payment to $firstName',
          amount: '₹450',
          subtitle: 'Paid • 12 Oct',
        ),
        const _ChatEntry(
          isOutgoing: true,
          isScratchCard: true,
          title: 'You earned a scratch card!',
          rewardTheme: ScratchCardTheme.blue,
          rewardAmount: '₹25',
        ),
        const _ChatEntry(isDateDivider: true, text: '14 Oct, 6:15 pm'),
        const _ChatEntry(
          isOutgoing: false,
          isPayment: true,
          title: 'Payment to you',
          amount: '₹1,200',
          subtitle: 'Paid • 14 Oct',
        ),
        const _ChatEntry(isDateDivider: true, text: '18 Oct, 11:05 am'),
        const _ChatEntry(isOutgoing: false, text: 'Dinner split done, thanks!'),
      ],
    );
  }

  if (key.contains('corey')) {
    return _ContactThreadSeed(
      phone: '+91 97654 11890',
      entries: [
        const _ChatEntry(isDateDivider: true, text: '05 Oct, 2:20 pm'),
        const _ChatEntry(
          isOutgoing: false,
          isPayment: true,
          title: 'Payment to you',
          amount: '₹850',
          subtitle: 'Paid • 05 Oct',
        ),
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          title: 'Payment to $firstName',
          amount: '₹320',
          subtitle: 'Paid • 09 Oct',
        ),
      ],
    );
  }

  if (key.contains('zain')) {
    return _ContactThreadSeed(
      phone: '+91 99102 77641',
      entries: [
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          title: 'Payment to $firstName',
          amount: '₹2,150',
          subtitle: 'Paid • 02 Oct',
        ),
        const _ChatEntry(
          isOutgoing: true,
          isScratchCard: true,
          title: 'You earned a scratch card!',
          rewardTheme: ScratchCardTheme.orange,
          rewardAmount: '₹40',
        ),
        const _ChatEntry(isDateDivider: true, text: '08 Oct, 8:42 pm'),
        const _ChatEntry(isOutgoing: true, text: 'Sent rent share 👍'),
      ],
    );
  }

  if (key.contains('angel')) {
    return _ContactThreadSeed(
      phone: '+91 90045 88219',
      entries: [
        const _ChatEntry(isDateDivider: true, text: '19 Sep, 5:10 pm'),
        const _ChatEntry(
          isOutgoing: false,
          isPayment: true,
          title: 'Payment to you',
          amount: '₹640',
          subtitle: 'Paid • 19 Sep',
        ),
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          title: 'Payment to $firstName',
          amount: '₹180',
          subtitle: 'Paid • 27 Sep',
        ),
      ],
    );
  }

  // Deterministic varied fallback for every other contact
  final code = name.codeUnits.fold<int>(0, (sum, c) => sum + c);
  final amounts = [
    '₹2,450',
    '₹4,890',
    '₹7,620',
    '₹12,350',
    '₹15,600',
    '₹18,740',
    '₹24,500',
    '₹31,200',
    '₹45,800',
    '₹58,400',
  ];
  final sentMonths = [
    ['08 Sep', '17 Sep', '24 Sep'],
    ['04 Oct', '12 Oct', '21 Oct'],
  ];
  final recvMonths = [
    ['06 Nov', '15 Nov', '26 Nov'],
    ['03 Dec', '11 Dec', '18 Dec'],
  ];
  final failDates = ['19 Dec', '23 Dec', '27 Dec'];
  final failedReasons = [
    'Account frozen ',
    'Bank server busy ',
    'Payment declined ',
  ];
  final sentAmt = amounts[code % amounts.length];
  final recvAmt = amounts[(code + 3) % amounts.length];
  final failAmt = amounts[(code + 5) % amounts.length];
  final d1 = sentMonths[code % sentMonths.length][code % 3];
  final d2 = recvMonths[(code + 1) % recvMonths.length][(code + 1) % 3];
  final d3 = failDates[code % failDates.length];
  final last4 = 1000 + ((code * 73) % 8999);
  final showCard = code.isEven;
  final showReceived = code % 3 == 0;
  final showFailed =
      key.startsWith('aarav') ||
      key.startsWith('priya') ||
      key.startsWith('rohan');
  final failReason = failedReasons[code % failedReasons.length];

  return _ContactThreadSeed(
    phone: '+91 98${(code % 89) + 10}2 $last4',
    entries: [
      _ChatEntry(
        isOutgoing: true,
        isPayment: true,
        title: 'Payment to $firstName',
        amount: sentAmt,
        subtitle: 'Paid • $d1',
      ),
      if (showCard)
        _ChatEntry(
          isOutgoing: true,
          isScratchCard: true,
          title: 'You earned a scratch card!',
          rewardTheme: code % 4 == 0
              ? ScratchCardTheme.orange
              : ScratchCardTheme.blue,
          rewardAmount: '₹${15 + (code % 35)}',
        ),
      if (showReceived) ...[
        _ChatEntry(isDateDivider: true, text: '$d2, ${(code % 9) + 1}:25 pm'),
        _ChatEntry(
          isOutgoing: false,
          isPayment: true,
          title: 'Payment to you',
          amount: recvAmt,
          subtitle: 'Paid • $d2',
        ),
      ],
      if (showFailed) ...[
        _ChatEntry(isDateDivider: true, text: '$d3, ${(code % 7) + 2}:40 pm'),
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          isFailed: true,
          title: 'Payment to $firstName',
          amount: failAmt,
          subtitle: 'Failed • $failReason',
        ),
      ],
    ],
  );
}

int _sortKeyForDate(String dateText) {
  final parts = dateText.trim().split(' ');
  if (parts.length < 2) return 0;
  final day = int.tryParse(parts[0]) ?? 0;
  final month = switch (parts[1].toLowerCase()) {
    'jan' => 1,
    'feb' => 2,
    'mar' => 3,
    'apr' => 4,
    'may' => 5,
    'jun' => 6,
    'jul' => 7,
    'aug' => 8,
    'sep' => 9,
    'oct' => 10,
    'nov' => 11,
    'dec' => 12,
    _ => 0,
  };
  return month * 100 + day;
}

/// Builds a unified Transaction history list matching each contact's chat thread
/// (sent, received, and failed entries).
List<TransactionItem> buildTransactionsFromChatSeeds() {
  final contacts = [
    ...AppHomeDummyData.people.where(
      (person) => !person.isMore && person.name != 'Self transfer',
    ),
    ...AppHomeDummyData.extraPeople,
  ];

  final collected = <({int sortKey, TransactionItem item})>[];

  for (final person in contacts) {
    final seed = _buildSeedForContact(person.name);
    String currentDate = '11 Sep';
    for (final entry in seed.entries) {
      if (entry.isDateDivider) {
        currentDate = entry.text.split(',').first.trim();
        continue;
      }
      if (!entry.isPayment) continue;

      String displayDate = currentDate;
      if (entry.subtitle.startsWith('Paid • ')) {
        displayDate = entry.subtitle.replaceFirst('Paid • ', '').trim();
      }
      final failedReason = entry.isFailed
          ? entry.subtitle.replaceFirst('Failed • ', '').trim()
          : null;

      collected.add((
        sortKey: _sortKeyForDate(displayDate),
        item: TransactionItem(
          name: person.name,
          date: displayDate,
          amount: entry.isOutgoing ? entry.amount : '+ ${entry.amount}',
          isIncoming: !entry.isOutgoing,
          isFailed: entry.isFailed,
          failedReason: failedReason,
          initial: person.initial,
          bgColor: person.bgColor,
          photoColors: person.photoColors,
          imageAsset: person.imageAsset,
        ),
      ));
    }
  }

  collected.sort((a, b) => b.sortKey.compareTo(a.sortKey));
  return collected.map((e) => e.item).toList();
}

/// Contact chat + payment thread with unique per-contact history and crisp card shadows.
class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.contactName,
    this.phoneNumber,
    this.initial = 'C',
    this.avatarColor = const Color(0xFF005B4F),
  });

  final String contactName;
  final String? phoneNumber;
  final String initial;
  final Color avatarColor;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final String _displayPhone;
  late final List<_ChatEntry> _entries;
  final Set<int> _scratchedIndices = {};

  @override
  void initState() {
    super.initState();
    final seed = _buildSeedForContact(widget.contactName);
    _displayPhone = widget.phoneNumber ?? seed.phone;
    _entries = List<_ChatEntry>.from(seed.entries);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _entries.add(_ChatEntry(isOutgoing: true, text: text));
      _messageController.clear();
    });
    _scrollToBottom();
  }

  Future<void> _openPayFlow() async {
    final failedAmount = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (context) => MoneyTransferScreen(
          recipientName: widget.contactName,
          phoneNumber: _displayPhone,
          initial: widget.initial,
          avatarColor: widget.avatarColor,
        ),
      ),
    );
    if (!mounted || failedAmount == null) return;
    final firstName = widget.contactName.split(' ').first;
    setState(() {
      _entries.add(
        _ChatEntry(
          isOutgoing: true,
          isPayment: true,
          isFailed: true,
          title: 'Payment to $firstName',
          amount: '₹$failedAmount',
          subtitle: 'Failed • Account frozen',
        ),
      );
    });
    _scrollToBottom();
  }

  void _openPaymentDetails(
    String amount,
    String subtitle,
    bool outgoing, {
    bool isFailed = false,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PaymentDetailsScreen(
          title: outgoing
              ? 'To ${widget.contactName}'
              : 'From ${widget.contactName}',
          amount: amount,
          dateText: subtitle.replaceAll('Paid • ', ''),
          isFailed: isFailed,
          avatarColor: widget.avatarColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 1.5,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        scrolledUnderElevation: 1.5,
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: widget.avatarColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.avatarColor.withValues(alpha: 0.28),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                widget.initial,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.contactName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  Text(
                    _displayPhone,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF5F6368),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showDemoAlert(context, 'Call contact'),
            icon: const Icon(Icons.call_outlined, color: Color(0xFF1F1F1F)),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
            onSelected: (value) => showDemoAlert(context, value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Refresh', child: Text('Refresh')),
              PopupMenuItem(value: 'Get help', child: Text('Get help')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final entry = _entries[index];
                if (entry.isDateDivider) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Divider(color: Color(0xFFE0E3EB)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            entry.text,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5F6368),
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Divider(color: Color(0xFFE0E3EB)),
                        ),
                      ],
                    ),
                  );
                }

                if (entry.isScratchCard) {
                  final isRevealed = _scratchedIndices.contains(index);
                  return Align(
                    alignment: Alignment.centerRight,
                    child: _ScratchCardBubble(
                      theme: entry.rewardTheme,
                      rewardAmount: entry.rewardAmount,
                      isRevealed: isRevealed,
                      onTap: () => ScratchCardScreen.show(
                        context,
                        theme: entry.rewardTheme,
                        rewardAmount: entry.rewardAmount,
                        initiallyRevealed: isRevealed,
                        onRevealed: () {
                          if (mounted && !_scratchedIndices.contains(index)) {
                            setState(() => _scratchedIndices.add(index));
                          }
                        },
                      ),
                    ),
                  );
                }

                if (entry.isPayment) {
                  return Align(
                    alignment: entry.isOutgoing
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: _PaymentBubble(
                      title: entry.title,
                      amount: entry.amount,
                      subtitle: entry.subtitle,
                      isFailed: entry.isFailed,
                      onTap: () => _openPaymentDetails(
                        entry.amount,
                        entry.subtitle,
                        entry.isOutgoing,
                        isFailed: entry.isFailed,
                      ),
                    ),
                  );
                }

                return Align(
                  alignment: entry.isOutgoing
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: entry.isOutgoing
                          ? const Color(0xFFD3E3FD)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: entry.isOutgoing
                          ? null
                          : Border.all(color: const Color(0xFFE8ECF2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      entry.text,
                      style: TextStyle(
                        fontSize: 14.5,
                        color: entry.isOutgoing
                            ? const Color(0xFF041E49)
                            : const Color(0xFF1F1F1F),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  FilledButton(
                    onPressed: _openPayFlow,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0B57D0),
                      elevation: 2,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 11,
                      ),
                    ),
                    child: const Text(
                      'Pay',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4F9),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFFE2E7F0)),
                      ),
                      child: TextField(
                        controller: _messageController,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: InputDecoration(
                          hintText: 'Message...',
                          hintStyle: const TextStyle(
                            fontSize: 14.5,
                            color: Color(0xFF5F6368),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 11,
                          ),
                          suffixIcon: IconButton(
                            onPressed: _sendMessage,
                            icon: const Icon(
                              Icons.send_rounded,
                              size: 20,
                              color: Color(0xFF444746),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentBubble extends StatelessWidget {
  const _PaymentBubble({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.onTap,
    this.isFailed = false,
  });

  final String title;
  final String amount;
  final String subtitle;
  final VoidCallback onTap;
  final bool isFailed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 244,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: isFailed ? const Color(0xFFFFF5F5) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isFailed ? const Color(0xFFF0C7C4) : const Color(0xFFECEFF4),
        ),
        boxShadow: [
          BoxShadow(
            color: (isFailed ? const Color(0xFFB3261E) : Colors.black)
                .withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  amount,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: isFailed
                        ? const Color(0xFFB3261E)
                        : const Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      isFailed
                          ? Icons.error_rounded
                          : Icons.check_circle_rounded,
                      size: 16,
                      color: isFailed
                          ? const Color(0xFFB3261E)
                          : const Color(0xFF146C2E),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        isFailed ? subtitle : '$subtitle',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isFailed
                              ? FontWeight.w500
                              : FontWeight.w400,
                          color: isFailed
                              ? const Color(0xFFB3261E)
                              : const Color(0xFF444746),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: Color(0xFF5F6368),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScratchCardBubble extends StatelessWidget {
  const _ScratchCardBubble({
    required this.theme,
    required this.rewardAmount,
    required this.isRevealed,
    required this.onTap,
  });

  final ScratchCardTheme theme;
  final String rewardAmount;
  final bool isRevealed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 244,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFECEFF4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isRevealed
                      ? 'You won $rewardAmount ()!'
                      : 'You earned a scratch card!',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 108,
                  width: double.infinity,
                  child: isRevealed
                      ? Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F9FF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFE3ECFA)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFFF4CC),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.celebration_rounded,
                                  size: 22,
                                  color: Color(0xFFF59E0B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                rewardAmount,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1F1F1F),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Stack(
                          alignment: Alignment.center,
                          children: [
                            // Soft stacked background card matching Figma Chat.png
                            Container(
                              width: 196,
                              height: 82,
                              decoration: BoxDecoration(
                                color: theme == ScratchCardTheme.blue
                                    ? const Color(0xFFD7E4FA)
                                    : const Color(0xFFFDE6C2),
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            SizedBox(
                              width: 168,
                              height: 98,
                              child: PatternedScratchCard(
                                theme: theme,
                                borderRadius: 14,
                                tiltAngle: -0.06,
                              ),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      isRevealed ? 'Cashback revealed' : 'Tap to view',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: Color(0xFF5F6368),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
