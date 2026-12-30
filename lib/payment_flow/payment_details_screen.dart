import 'package:flutter/material.dart';

import '../shared/demo_alert.dart';

/// Expandable transaction details screen matching Payment.png & Payment expanded.png.
class PaymentDetailsScreen extends StatefulWidget {
  const PaymentDetailsScreen({
    super.key,
    required this.title,
    required this.amount,
    required this.dateText,
    this.isFailed = false,
    this.avatarColor,
  });

  final String title;
  final String amount;
  final String dateText;
  final bool isFailed;
  final Color? avatarColor;

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  bool _expanded = false;

  static const List<Color> _avatarPalette = [
    Color(0xFF0B57D0), // Blue
    Color(0xFFD81B60), // Pink
    Color(0xFF00897B), // Teal
    Color(0xFF6A1B9A), // Purple
    Color(0xFFEF6C00), // Orange
    Color(0xFF2E7D32), // Green
    Color(0xFFC62828), // Red
    Color(0xFF4527A0), // Deep Purple
    Color(0xFF00838F), // Cyan
    Color(0xFF5D4037), // Brown
  ];

  Color _resolveAvatarColor() {
    if (widget.avatarColor != null) return widget.avatarColor!;
    final name = widget.title
        .replaceFirst(RegExp(r'^(To|From)\s+'), '')
        .trim()
        .toLowerCase();
    var hash = 0;
    for (final codeUnit in name.codeUnits) {
      hash = (hash * 31 + codeUnit) & 0x7fffffff;
    }
    return _avatarPalette[hash % _avatarPalette.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => showDemoAlert(context, 'Download receipt'),
            icon: const Icon(Icons.download_outlined, color: Color(0xFF1F1F1F)),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
            onSelected: (value) => showDemoAlert(context, value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Get help', child: Text('Get help')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                children: [
                  // Container(
                  //   padding: const EdgeInsets.symmetric(
                  //     horizontal: 10,
                  //     vertical: 4,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     color: const Color(0xFFFFF4CC),
                  //     borderRadius: BorderRadius.circular(12),
                  //     border: Border.all(color: const Color(0xFFF5B700)),
                  //   ),
                  //   // child: const Text(
                  //   //   'RECEIPT • SAMPLE DATA ONLY',
                  //   //   style: TextStyle(
                  //   //     fontSize: 10,
                  //   //     fontWeight: FontWeight.w800,
                  //   //     letterSpacing: 0.5,
                  //   //     color: Color(0xFF6B4800),
                  //   //   ),
                  //   // ),
                  // ),
                  const SizedBox(height: 18),
                  Builder(
                    builder: (context) {
                      final baseColor = _resolveAvatarColor();
                      final darkColor = Color.lerp(
                        baseColor,
                        Colors.black,
                        0.25,
                      )!;
                      return Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [baseColor, darkColor],
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 34,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.amount,
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        widget.isFailed
                            ? Icons.error_rounded
                            : Icons.check_circle_rounded,
                        size: 18,
                        color: widget.isFailed
                            ? const Color(0xFFB3261E)
                            : const Color(0xFF146C2E),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.isFailed
                            ? 'Failed — Account frozen'
                            : 'Completed',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: widget.isFailed
                              ? const Color(0xFFB3261E)
                              : const Color(0xFF1F1F1F),
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(
                      color: Color(0xFFE0E3EB),
                      indent: 60,
                      endIndent: 60,
                    ),
                  ),
                  Text(
                    widget.dateText,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF444746),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE6EAF2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 16,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => setState(() => _expanded = !_expanded),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(14),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  width: 42,
                                  height: 28,
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: const Color(0xFFE0E3EB),
                                    ),
                                  ),
                                  child: Image.asset(
                                    'assets/images/axis_bank.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    'Axis Bank ••••6490',
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1F1F1F),
                                    ),
                                  ),
                                ),
                                Icon(
                                  _expanded
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: const Color(0xFF1F1F1F),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Divider(height: 1, color: Color(0xFFE0E3EB)),
                        if (_expanded) ...[
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      size: 13,
                                      color: Color(0xFF0B57D0),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      'Payment started',
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        color: Color(0xFF1F1F1F),
                                      ),
                                    ),
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(left: 5.5),
                                  child: SizedBox(
                                    height: 18,
                                    child: VerticalDivider(
                                      width: 2,
                                      thickness: 1.5,
                                      color: Color(0xFFBFC6D4),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      widget.isFailed
                                          ? Icons.error_rounded
                                          : Icons.check_circle_rounded,
                                      size: 16,
                                      color: widget.isFailed
                                          ? const Color(0xFFB3261E)
                                          : const Color(0xFF146C2E),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      widget.isFailed
                                          ? 'Payment failed'
                                          : 'Payment completed',
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        color: widget.isFailed
                                            ? const Color(0xFFB3261E)
                                            : const Color(0xFF146C2E),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Divider(height: 1, color: Color(0xFFE0E3EB)),
                        ],
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Builder(
                            builder: (context) {
                              final isIncoming = widget.title.startsWith(
                                'From ',
                              );
                              final contactName = widget.title
                                  .replaceFirst(RegExp(r'^(To|From)\s+'), '')
                                  .trim();
                              final handleSlug = contactName
                                  .toLowerCase()
                                  .replaceAll(RegExp(r'[^a-z0-9]'), '');
                              final partyLabel = isIncoming
                                  ? 'From: $contactName'
                                  : 'To: $contactName';
                              final partyHandle = handleSlug.isEmpty
                                  ? '@okaxis'
                                  : 'Pay • $handleSlug@okaxis';

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const _DetailRow(
                                    label: 'Google transaction ID',
                                    value: 'CICAgITskJf-MQ',
                                  ),
                                  const SizedBox(height: 14),
                                  _DetailRow(
                                    label: partyLabel,
                                    value: partyHandle,
                                  ),
                                  const SizedBox(height: 14),
                                  const _DetailRow(
                                    label:
                                        'From: ANKUSH HARIBHAU DOTRE (Axis Bank)',
                                    value: 'Pay• ••••ps-5@okaxis',
                                  ),
                                  const SizedBox(height: 14),
                                  const _DetailRow(
                                    label: 'Reference ID',
                                    value: '243401502028',
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  // const Text(
                  //   // 'Sample UI receipt for testing & design preview only.',
                  //   textAlign: TextAlign.center,
                  //   style: TextStyle(fontSize: 12, color: Color(0xFF5F6368)),
                  // ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE8EAED))),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => showDemoAlert(context, 'Having issues?'),
                  icon: const Icon(
                    Icons.help_outline_rounded,
                    size: 18,
                    color: Color(0xFF0B57D0),
                  ),
                  label: const Text(
                    'Having issues?',
                    style: TextStyle(color: Color(0xFF1F1F1F)),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFDADCE0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F1F1F),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF5F6368)),
        ),
      ],
    );
  }
}
