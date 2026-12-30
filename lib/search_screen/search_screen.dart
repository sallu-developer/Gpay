import 'package:flutter/material.dart';

import '../bank_transfer/bank_transfer_screen.dart';
import '../pay_anyone/pay_anyone_models.dart';
import '../recharge_screen/home_screen.dart';
import '../shared/demo_alert.dart';

class _SearchCategory {
  const _SearchCategory({
    required this.label,
    required this.icon,
    this.opensRecharge = false,
  });

  final String label;
  final IconData icon;
  final bool opensRecharge;
}

class _SearchRecentItem {
  const _SearchRecentItem({
    required this.name,
    required this.subtitle,
    this.isTelecom = false,
    this.initial,
    this.bgColor,
    this.photoColors,
  });

  final String name;
  final String subtitle;
  final bool isTelecom;
  final String? initial;
  final Color? bgColor;
  final List<Color>? photoColors;
}

/// Global Search screen matching the uploaded Figma design.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const List<_SearchCategory> _categories = [
    _SearchCategory(
      label: 'Mobile\nrecharge',
      icon: Icons.mobile_friendly_outlined,
      opensRecharge: true,
    ),
    _SearchCategory(label: 'DTH /\nCable TV', icon: Icons.tv_outlined),
    _SearchCategory(
      label: 'Electricity',
      icon: Icons.lightbulb_outline_rounded,
    ),
    _SearchCategory(
      label: 'Postpaid\nmobile',
      icon: Icons.currency_rupee_rounded,
    ),
    _SearchCategory(label: 'Credit cards', icon: Icons.credit_card_outlined),
  ];

  static const List<_SearchRecentItem> _recentItems = [
    _SearchRecentItem(
      name: 'Airtel Prepaid8723',
      subtitle: 'Mobile recharge',
      isTelecom: true,
    ),
    _SearchRecentItem(
      name: 'Adrian Cole',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF8D6E63), Color(0xFF4E342E)],
    ),
    _SearchRecentItem(
      name: 'James Vaccaro',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF546E7A), Color(0xFF263238)],
    ),
    _SearchRecentItem(
      name: 'Kaylynn Press',
      subtitle: 'Mobile recharge',
      initial: 'K',
      bgColor: Color(0xFF005B4F),
    ),
    _SearchRecentItem(
      name: 'Ruben Bator',
      subtitle: 'Mobile recharge',
      photoColors: [Color(0xFF78909C), Color(0xFF37474F)],
    ),
  ];

  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  List<_SearchRecentItem> get _filteredRecent {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _recentItems;
    return _recentItems
        .where((item) => item.name.toLowerCase().contains(q))
        .toList();
  }

  List<PayContactItem> get _filteredPeople {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return PayAnyoneDummyData.allPeople;
    return PayAnyoneDummyData.allPeople
        .where(
          (item) =>
              item.name.toLowerCase().contains(q) ||
              item.subtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final recent = _filteredRecent;
    final people = _filteredPeople;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  const Text(
                    'Suggested categories',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _categories
                        .map(
                          (category) => Expanded(
                            child: InkWell(
                              onTap: () {
                                if (category.opensRecharge) {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (context) =>
                                          const RechargeScreen(
                                            showBottomNav: true,
                                          ),
                                    ),
                                  );
                                } else {
                                  _showMessage(
                                    '${category.label.replaceAll('\n', ' ')}',
                                  );
                                }
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFE3EDFE),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        category.icon,
                                        size: 21,
                                        color: const Color(0xFF041E49),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      category.label,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        height: 1.2,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF1F1F1F),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  if (recent.isNotEmpty) ...[
                    const SizedBox(height: 24),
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
                      (item) => _SearchRow(
                        name: item.name,
                        subtitle: item.subtitle,
                        avatar: _buildRecentAvatar(item),
                        onTap: () => _showMessage('${item.name}'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  const Text(
                    'All people on UPI',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (people.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 18),
                      child: Text(
                        'No matching people found.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF5F6368),
                        ),
                      ),
                    )
                  else
                    ...people.map(
                      (person) => _SearchRow(
                        name: person.name,
                        subtitle: person.subtitle,
                        avatar: _buildPersonAvatar(person),
                        onTap: () {
                          if (person.opensSelfTransfer) {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (context) => const BankTransferScreen(
                                  initialTabIndex: 1,
                                ),
                              ),
                            );
                          } else {
                            _showMessage('${person.name}');
                          }
                        },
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

  Widget _buildSearchHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 4, 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF747775), width: 1.1),
              ),
              child: TextField(
                controller: _controller,
                autofocus: true,
                onChanged: (value) => setState(() => _query = value),
                textInputAction: TextInputAction.search,
                style: const TextStyle(
                  fontSize: 15.5,
                  color: Color(0xFF1F1F1F),
                ),
                decoration: InputDecoration(
                  hintText: 'Pay anyone on UPI',
                  hintStyle: const TextStyle(
                    fontSize: 15.5,
                    color: Color(0xFF9AA0A6),
                  ),
                  prefixIcon: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFF1F1F1F),
                      size: 22,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 20,
                            color: Color(0xFF5F6368),
                          ),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 11,
                  ),
                ),
              ),
            ),
          ),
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
    );
  }

  Widget _buildRecentAvatar(_SearchRecentItem item) {
    if (item.isTelecom) {
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE0E3EB), width: 1.1),
        ),
        alignment: Alignment.center,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'a',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE40000),
                height: 0.9,
              ),
            ),
            Text(
              'airtel',
              style: TextStyle(
                fontSize: 7.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFFE40000),
                height: 1.0,
              ),
            ),
          ],
        ),
      );
    }

    if (item.initial != null) {
      return Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: item.bgColor ?? const Color(0xFF005B4F),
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

  Widget _buildPersonAvatar(PayContactItem item) {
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

class _SearchRow extends StatelessWidget {
  const _SearchRow({
    required this.name,
    required this.subtitle,
    required this.avatar,
    required this.onTap,
  });

  final String name;
  final String subtitle;
  final Widget avatar;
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
            avatar,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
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
                    subtitle,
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
