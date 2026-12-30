import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_colors.dart';

/// Referrals screen matching the uploaded pastel hero + earnings + cards + list layout.
/// Uses fictional sample contacts and clear sample/ reward labeling.
class ReferralsScreen extends StatefulWidget {
  const ReferralsScreen({super.key});

  @override
  State<ReferralsScreen> createState() => _ReferralsScreenState();
}

class _ReferralsScreenState extends State<ReferralsScreen> {
  static const String _referralCode = 'PAY50';

  static const _sampleContacts = [
    (name: 'Aarav', phone: '+91 90000 00001', color: Color(0xFF00897B)),
    (name: 'Priya Sharma', phone: '+91 90000 00002', color: Color(0xFF5D4037)),
    (name: 'Rohan', phone: '+91 90000 00003', color: Color(0xFF4A148C)),
    (name: 'Neha Verma', phone: '+91 90000 00004', color: Color(0xFF1565C0)),
  ];

  bool _showSearch = false;
  String _query = '';

  void _copyInvite(String message) {
    Clipboard.setData(const ClipboardData(text: _referralCode));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$message (code: $_referralCode)'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _showInfoSheet({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required List<({String heading, String body})> items,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDADCE0),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: iconColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppHomeColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...items.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F7FC),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.heading,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry.body,
                          style: const TextStyle(
                            fontSize: 13,
                            height: 1.38,
                            color: AppHomeColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppHomeColors.primaryBlue,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text(
                    'Got it',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'REAL REWARDS',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: AppHomeColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final contacts = q.isEmpty
        ? _sampleContacts
        : _sampleContacts
              .where(
                (c) =>
                    c.name.toLowerCase().contains(q) ||
                    c.phone.toLowerCase().contains(q),
              )
              .toList();

    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _ReferHeaderBanner(
                  onBack: () => Navigator.of(context).pop(),
                  onReferNow: () => _copyInvite('Invite code copied'),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const Text(
                      'Your referrals',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F6FB),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE2FF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.redeem_rounded,
                              color: Color(0xFF7C3AED),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '₹101',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppHomeColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  'Referral earnings ()',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppHomeColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => _showInfoSheet(
                              title: 'Referral earnings ()',
                              icon: Icons.redeem_rounded,
                              iconColor: const Color(0xFF7C3AED),
                              iconBg: const Color(0xFFEDE2FF),
                              items: const [
                                (
                                  heading: 'Total sample earnings: ₹101',
                                  body:
                                      'Includes sample welcome-back and referral preview rewards.',
                                ),
                                (
                                  heading: 'How payouts work',
                                  body:
                                      'In this  UI preview, no real cashback is credited to any bank account.',
                                ),
                              ],
                            ),
                            child: const Text(
                              'See more',
                              style: TextStyle(
                                color: AppHomeColors.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 18, 12, 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F6FB),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '1 friend successfully referred',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppHomeColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                InkWell(
                                  onTap: () => _showInfoSheet(
                                    title: 'Referral history ()',
                                    icon: Icons.group_add_rounded,
                                    iconColor: AppHomeColors.primaryBlue,
                                    iconBg: const Color(0xFFE3EEFF),
                                    items: const [
                                      (
                                        heading: '1 sample referral completed',
                                        body:
                                            'Joined using  invite code $_referralCode.',
                                      ),
                                    ],
                                  ),
                                  child: const Text(
                                    'View history',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppHomeColors.primaryBlue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 84,
                            height: 62,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE3EEFF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.group_add_rounded,
                              color: AppHomeColors.primaryBlue,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    const Text(
                      'How to earn',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _EarnCard(
                            badgeText: 'Earn ₹121',
                            title: 'Invite new\nfriends',
                            topBg: const Color(0xFFF2F7FF),
                            bottomBg: const Color(0xFFD9E7FF),
                            icon: Icons.mark_email_read_rounded,
                            iconColor: const Color(0xFF1A73E8),
                            onTap: () =>
                                _copyInvite('New friend invite copied'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _EarnCard(
                            badgeText: 'Earn ₹21',
                            title: 'Welcome\nfriends back',
                            topBg: const Color(0xFFFBF5FF),
                            bottomBg: const Color(0xFFEDE0FF),
                            icon: Icons.card_giftcard_rounded,
                            iconColor: const Color(0xFFF59E0B),
                            onTap: () =>
                                _copyInvite('Welcome back invite copied'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    const Text(
                      'Learn more',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _LearnCard(
                            label: 'Full rules',
                            icon: Icons.checklist_rounded,
                            iconColor: const Color(0xFF1A73E8),
                            onTap: () => _showInfoSheet(
                              title: 'Full rules ()',
                              icon: Icons.checklist_rounded,
                              iconColor: const Color(0xFF1A73E8),
                              iconBg: const Color(0xFFDCEBFF),
                              items: const [
                                (
                                  heading: '1. Share your invite code',
                                  body:
                                      'Use sample code $_referralCode from the Refer now button or contact list.',
                                ),
                                (
                                  heading: '2. Sample onboarding flow',
                                  body:
                                      'Friends entering a code during onboarding count as a  referral.',
                                ),
                                (
                                  heading: '3. Prototype notice',
                                  body:
                                      'This screen is strictly a static UI preview — no real cashback or offers are issued.',
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _LearnCard(
                            label: 'FAQ',
                            icon: Icons.help_outline_rounded,
                            iconColor: const Color(0xFF5F6368),
                            onTap: () => _showInfoSheet(
                              title: 'FAQ ()',
                              icon: Icons.help_outline_rounded,
                              iconColor: const Color(0xFF0B57D0),
                              iconBg: const Color(0xFFE8F0FE),
                              items: const [
                                (
                                  heading: 'Are these rewards real?',
                                  body:
                                      'No. All referral amounts and entries on this screen are sample UI data.',
                                ),
                                (
                                  heading: 'Where can I copy the code?',
                                  body:
                                      'Tap "Refer now" at the top or "Invite" next to any sample contact.',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Refer friends',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                              color: AppHomeColors.textPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              setState(() => _showSearch = !_showSearch),
                          icon: Icon(
                            _showSearch
                                ? Icons.close_rounded
                                : Icons.search_rounded,
                            color: AppHomeColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    if (_showSearch) ...[
                      TextField(
                        autofocus: true,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: 'Search sample contacts',
                          prefixIcon: const Icon(Icons.search_rounded),
                          filled: true,
                          fillColor: const Color(0xFFF0F4F9),
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    ...contacts.map(
                      (contact) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: contact.color,
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    contact.phone,
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w500,
                                      color: AppHomeColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    contact.name,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppHomeColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () => _copyInvite(
                                'Invite ready for ${contact.name}',
                              ),
                              child: const Text(
                                'Invite',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppHomeColors.primaryBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Center(
                      child: Text(
                        '',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: AppHomeColors.textSecondary,
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
          // Frosted white backing behind the status bar so scrolled content stays clean.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topPadding,
            child: IgnorePointer(
              child: ColoredBox(color: Colors.white.withValues(alpha: 0.90)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReferHeaderBanner extends StatelessWidget {
  const _ReferHeaderBanner({required this.onBack, required this.onReferNow});

  final VoidCallback onBack;
  final VoidCallback onReferNow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFEAF3FF), Color(0xFFDCEBFF)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 196,
          child: Stack(
            children: [
              Positioned(
                right: 14,
                bottom: 8,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 34,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF5F6368),
                          width: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Transform.rotate(
                      angle: -0.25,
                      child: const Icon(
                        Icons.send_rounded,
                        size: 38,
                        color: Color(0xFFF9AB00),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 34,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF5F6368),
                          width: 1.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.mark_email_unread_rounded,
                        size: 20,
                        color: Color(0xFF1A73E8),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 4,
                left: 4,
                right: 4,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onBack,
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        color: AppHomeColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                top: 66,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Refer friends & earn cashback',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: AppHomeColors.textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.tonal(
                      onPressed: onReferNow,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFC8E0FF),
                        foregroundColor: const Color(0xFF041E49),
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Refer now',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EarnCard extends StatelessWidget {
  const _EarnCard({
    required this.badgeText,
    required this.title,
    required this.topBg,
    required this.bottomBg,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final String badgeText;
  final String title;
  final Color topBg;
  final Color bottomBg;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 18),
              color: topBg,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 17,
                          height: 17,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF59E0B),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.currency_rupee_rounded,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          badgeText,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Icon(icon, size: 58, color: iconColor),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              color: bottomBg,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                  color: AppHomeColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LearnCard extends StatelessWidget {
  const _LearnCard({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 100,
              color: const Color(0xFFD0E7FA),
              alignment: Alignment.center,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 32, color: iconColor),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              color: const Color(0xFFF3F6FB),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppHomeColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
