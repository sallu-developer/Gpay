import 'package:flutter/material.dart';

import '../bank_transfer/bank_transfer_screen.dart';
import '../chat_screen/chat_screen.dart';
import '../payment_flow/money_transfer_screen.dart';
import '../shared/demo_alert.dart';
import 'pay_anyone_models.dart';

/// "Pay anyone" screen matching the uploaded Figma design.
class PayAnyoneScreen extends StatefulWidget {
  const PayAnyoneScreen({super.key});

  @override
  State<PayAnyoneScreen> createState() => _PayAnyoneScreenState();
}

class _PayAnyoneScreenState extends State<PayAnyoneScreen> {
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();
  bool _numericMode = false;
  String _query = '';

  @override
  void dispose() {
    _inputController.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  List<PayContactItem> _filter(List<PayContactItem> list) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return list;
    return list
        .where(
          (item) =>
              item.name.toLowerCase().contains(q) ||
              item.subtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  void _toggleKeyboardMode() {
    setState(() => _numericMode = !_numericMode);
    _inputFocusNode.unfocus();
    Future.microtask(() {
      if (mounted) _inputFocusNode.requestFocus();
    });
  }

  String get _trimmedInput => _query.trim();

  bool get _isPayableDirectEntry {
    final text = _trimmedInput;
    if (text.isEmpty) return false;
    final digits = text.replaceAll(RegExp(r'\D'), '');
    final isPhoneLike = digits.length >= 6 && RegExp(r'^[\d\s+\-]+$').hasMatch(text);
    final isUpiLike = text.contains('@') && text.length >= 5;
    return isPhoneLike || isUpiLike;
  }

  String _formatDirectDisplay(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (raw.contains('@')) return raw;
    if (digits.length == 10) {
      return '+91 ${digits.substring(0, 5)} ${digits.substring(5)}';
    }
    return raw;
  }

  Color _avatarColorFor(String text) {
    const palette = [
      Color(0xFF0B57D0),
      Color(0xFFD81B60),
      Color(0xFF00897B),
      Color(0xFF6A1B9A),
      Color(0xFFEF6C00),
      Color(0xFF2E7D32),
    ];
    final hash = text.codeUnits.fold<int>(0, (sum, c) => sum + c);
    return palette[hash % palette.length];
  }

  void _openDirectPayment(String raw) {
    final display = _formatDirectDisplay(raw);
    final isUpi = raw.contains('@');
    final initial = isUpi
        ? raw[0].toUpperCase()
        : (display.replaceAll(RegExp(r'\D'), '').isNotEmpty
            ? display.replaceAll(RegExp(r'\D'), '').substring(0, 1)
            : 'P');
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => MoneyTransferScreen(
          recipientName: display,
          phoneNumber: isUpi ? 'UPI ID • $raw' : display,
          initial: initial,
          avatarColor: _avatarColorFor(raw),
        ),
      ),
    );
  }

  void _showContactsSheet() {
    final contacts = [
      ...PayAnyoneDummyData.recent,
      ...PayAnyoneDummyData.allPeople.where(
        (item) => !item.opensSelfTransfer && item.name != 'Split expense',
      ),
    ];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: SizedBox(
          height: MediaQuery.sizeOf(sheetContext).height * 0.62,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDADCE0),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Select contact',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F1F1F),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFECEFF4)),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    final contact = contacts[index];
                    return _ContactTile(
                      item: contact,
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        _onContactTap(contact);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onContactTap(PayContactItem item) {
    if (item.opensSelfTransfer) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => const BankTransferScreen(initialTabIndex: 1),
        ),
      );
      return;
    }
    if (item.name == 'Split expense') {
      _showMessage('Split expense');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => ChatScreen(
          contactName: item.name,
          initial: item.initial ?? item.name[0],
          avatarColor: item.bgColor ?? const Color(0xFF005B4F),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recent = _filter(PayAnyoneDummyData.recent);
    final allPeople = _filter(PayAnyoneDummyData.allPeople);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
            onSelected: (value) => _showMessage('$value'),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Get help', child: Text('Get help')),
              PopupMenuItem(
                value: 'Send feedback',
                child: Text('Send feedback'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          const Text(
            'Pay anyone',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 4),
          const Text.rich(
            TextSpan(
              text: 'Pay any ',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF444746)),
              children: [
                TextSpan(
                  text: 'UPI',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF1F1F1F),
                    letterSpacing: -0.2,
                  ),
                ),
                TextSpan(text: ' app using name, number or UPI ID'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: const Color(0xFF3C4043),
                      width: 1.1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          focusNode: _inputFocusNode,
                          keyboardType: _numericMode
                              ? TextInputType.phone
                              : TextInputType.text,
                          textInputAction: TextInputAction.done,
                          onChanged: (value) => setState(() => _query = value),
                          onSubmitted: (value) {
                            if (_isPayableDirectEntry) {
                              _openDirectPayment(value.trim());
                            }
                          },
                          style: const TextStyle(fontSize: 15.5),
                          decoration: const InputDecoration(
                            hintText: 'Enter UPI ID or number',
                            hintStyle: TextStyle(
                              fontSize: 15.5,
                              color: Color(0xFF747775),
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 28,
                        color: const Color(0xFFDADCE0),
                      ),
                      InkWell(
                        onTap: _toggleKeyboardMode,
                        borderRadius: const BorderRadius.horizontal(
                          right: Radius.circular(6),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Text(
                            _numericMode ? 'ABC' : '123',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF0B57D0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _showContactsSheet,
                icon: const Icon(
                  Icons.person_rounded,
                  color: Color(0xFF0B57D0),
                  size: 26,
                ),
              ),
            ],
          ),
          if (_isPayableDirectEntry) ...[
            const SizedBox(height: 18),
            _DirectPayProfileCard(
              displayText: _formatDirectDisplay(_trimmedInput),
              isUpi: _trimmedInput.contains('@'),
              avatarColor: _avatarColorFor(_trimmedInput),
              onTap: () => _openDirectPayment(_trimmedInput),
            ),
          ],
          if (recent.isNotEmpty) ...[
            const SizedBox(height: 26),
            const Text(
              'Recent',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1F1F1F),
              ),
            ),
            const SizedBox(height: 10),
            ...recent.map(
              (person) => _ContactTile(
                item: person,
                onTap: () => _onContactTap(person),
              ),
            ),
          ],
          const SizedBox(height: 22),
          const Text(
            'All people on UPI',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 10),
          if (allPeople.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No matching contacts found.',
                style: TextStyle(fontSize: 14, color: Color(0xFF5F6368)),
              ),
            )
          else
            ...allPeople.map(
              (person) => _ContactTile(
                item: person,
                onTap: () => _onContactTap(person),
              ),
            ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.item, required this.onTap});

  final PayContactItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            _ContactAvatar(item: item),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF5F6368),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactAvatar extends StatelessWidget {
  const _ContactAvatar({required this.item});

  final PayContactItem item;

  @override
  Widget build(BuildContext context) {
    if (item.imageAsset != null) {
      return CircleAvatar(
        radius: 21,
        backgroundImage: AssetImage(item.imageAsset!),
      );
    }

    if (item.icon != null) {
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: item.bgColor ?? const Color(0xFFE3EDFE),
        ),
        child: Icon(item.icon, size: 22, color: const Color(0xFF041E49)),
      );
    }

    if (item.initial != null) {
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: item.bgColor ?? const Color(0xFF0B57D0),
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

    final colors =
        item.photoColors ?? const [Color(0xFF607D8B), Color(0xFF37474F)];
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: const Icon(Icons.person, size: 24, color: Color(0xFFECEFF1)),
    );
  }
}

class _DirectPayProfileCard extends StatelessWidget {
  const _DirectPayProfileCard({
    required this.displayText,
    required this.isUpi,
    required this.avatarColor,
    required this.onTap,
  });

  final String displayText;
  final bool isUpi;
  final Color avatarColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF3F6FC),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: avatarColor,
                child: Icon(
                  isUpi ? Icons.alternate_email_rounded : Icons.person_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isUpi
                          ? 'Tap to pay this UPI ID'
                          : 'Tap to pay this number',
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF5F6368),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: onTap,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0B57D0),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                ),
                child: const Text(
                  'Pay',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
