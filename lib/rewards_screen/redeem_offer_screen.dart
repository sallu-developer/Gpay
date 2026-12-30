import 'package:flutter/material.dart';

import '../shared/demo_alert.dart';

/// Voucher/offer redemption screen matching Redeem offer.png.
class RedeemOfferScreen extends StatefulWidget {
  const RedeemOfferScreen({super.key});

  @override
  State<RedeemOfferScreen> createState() => _RedeemOfferScreenState();
}

class _RedeemOfferScreenState extends State<RedeemOfferScreen> {
  bool _codeRevealed = false;
  bool _detailsExpanded = true;
  bool _howToExpanded = false;
  bool _termsExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Color(0xFF1F1F1F)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Color(0xFF0A2472),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.flight_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IndiGo Airlines',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                Text(
                  'Sponsored • ',
                  style: TextStyle(fontSize: 11.5, color: Color(0xFF5F6368)),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showDemoAlert(context, 'Share offer'),
            icon: const Icon(Icons.share_outlined, color: Color(0xFF1F1F1F)),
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
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              children: [
                Container(
                  height: 182,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF3A8DDE), Color(0xFFBEE2FA)],
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.airplanemode_active_rounded,
                    size: 76,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5C4300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      '9d left',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Get 50% Extra',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  ' BluChips + up to 15% off on flights',
                  style: TextStyle(fontSize: 14.5, color: Color(0xFF444746)),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EEF7),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _codeRevealed ? 'FLY50' : '••••••••••••',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: _codeRevealed ? 1.5 : 2.0,
                            color: const Color(0xFF1F1F1F),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _codeRevealed = true),
                        child: Text(
                          _codeRevealed ? 'Revealed' : 'Get code',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF0B57D0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _ExpandableInfoSection(
                  title: 'Details',
                  expanded: _detailsExpanded,
                  onToggle: () =>
                      setState(() => _detailsExpanded = !_detailsExpanded),
                  body:
                      '• Sample offer preview for UI testing\n• Extra discount applies to  flight booking flow\n• Not redeemable for real-world transactions',
                ),
                const Divider(height: 1, color: Color(0xFFE0E3EB)),
                _ExpandableInfoSection(
                  title: 'How to redeem',
                  expanded: _howToExpanded,
                  onToggle: () =>
                      setState(() => _howToExpanded = !_howToExpanded),
                  body:
                      'Tap "Get code" above to reveal the sample coupon code.',
                ),
                const Divider(height: 1, color: Color(0xFFE0E3EB)),
                _ExpandableInfoSection(
                  title: 'Terms & conditions',
                  expanded: _termsExpanded,
                  onToggle: () =>
                      setState(() => _termsExpanded = !_termsExpanded),
                  body: 'This voucher screen is purely a static Flutter UI .',
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text(
                      'Like this voucher?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => showDemoAlert(context, 'Liked voucher'),
                      icon: const Icon(
                        Icons.thumb_up_outlined,
                        color: Color(0xFF0B57D0),
                      ),
                    ),
                    IconButton(
                      onPressed: () => showDemoAlert(context, 'Disliked voucher'),
                      icon: const Icon(
                        Icons.thumb_down_outlined,
                        color: Color(0xFF0B57D0),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton.icon(
                  onPressed: () => showDemoAlert(context, 'Redeem offer'),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: const Text('Redeem now'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0B57D0),
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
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

class _ExpandableInfoSection extends StatelessWidget {
  const _ExpandableInfoSection({
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.body,
  });

  final String title;
  final bool expanded;
  final VoidCallback onToggle;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                ),
                Icon(
                  expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: const Color(0xFF444746),
                ),
              ],
            ),
          ),
        ),
        if (expanded)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              body,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: Color(0xFF444746),
              ),
            ),
          ),
      ],
    );
  }
}
