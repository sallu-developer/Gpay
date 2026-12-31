import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bank_transfer/bank_transfer_screen.dart';
import '../chat_screen/chat_screen.dart';
import '../money_screen/check_balance_screen.dart';
import '../money_screen/money_models.dart';
import '../money_screen/money_screen.dart';
import '../pay_anyone/pay_anyone_screen.dart';
import '../profile_screen/profile_screen.dart';
import '../recharge_screen/home_screen.dart';
import '../rewards_screen/rewards_screen.dart';
import '../scanner_screen/scanner_screen.dart';
import '../search_screen/search_screen.dart';
import '../transaction_history/transaction_history_screen.dart';
import '../recharge_screen/widgets/home_bottom_nav.dart';
import '../shared/demo_alert.dart';
import 'gift_cards_screen.dart';
import 'home_colors.dart';
import 'home_models.dart';
import 'offers_screen.dart';
import 'referrals_screen.dart';
import 'widgets/bills_recharges_section.dart';
import 'widgets/gift_and_money_cards.dart';
import 'widgets/hero_header.dart';
import 'widgets/people_grid_section.dart';
import 'widgets/quick_actions_row.dart';

/// Main Home Screen matching the uploaded Figma design.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;
  String _searchQuery = '';
  bool _showAllPeople = false;
  bool _showAllBusinesses = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<AvatarPersonItem> get _filteredPeople {
    final basePeople = AppHomeDummyData.people
        .where((person) => !person.isMore)
        .toList();
    final query = _searchQuery.trim().toLowerCase();
    if (query.isNotEmpty) {
      return [...basePeople, ...AppHomeDummyData.extraPeople]
          .where((person) => person.name.toLowerCase().contains(query))
          .toList();
    }
    if (_showAllPeople) {
      return [
        ...basePeople,
        ...AppHomeDummyData.extraPeople,
        const AvatarPersonItem(
          name: 'Less',
          isMore: true,
          icon: Icons.keyboard_arrow_up_rounded,
        ),
      ];
    }
    return AppHomeDummyData.people;
  }

  List<AvatarPersonItem> get _visibleBusinesses {
    if (!_showAllBusinesses) return AppHomeDummyData.businesses;
    final baseBusinesses = AppHomeDummyData.businesses
        .where((business) => !business.isMore)
        .toList();
    return [
      ...baseBusinesses,
      ...AppHomeDummyData.extraBusinesses,
      const AvatarPersonItem(
        name: 'Less',
        isMore: true,
        icon: Icons.keyboard_arrow_up_rounded,
      ),
    ];
  }

  void _openRechargeScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const RechargeScreen(showBottomNav: false),
      ),
    );
  }

  void _openPayAnyoneScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const PayAnyoneScreen()),
    );
  }

  void _openBankTransferScreen({int initialTabIndex = 0}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) =>
            BankTransferScreen(initialTabIndex: initialTabIndex),
      ),
    );
  }

  void _openScannerScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const ScannerScreen()),
    );
  }

  void _openSearchScreen() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const SearchScreen()));
  }

  void _showDemoMessage(String message) {
    showDemoAlert(context, message);
  }

  Future<void> _openWebsite(String? url, String fallbackLabel) async {
    if (url == null || url.isEmpty) {
      _showDemoMessage(fallbackLabel);
      return;
    }
    final uri = Uri.parse(url);
    try {
      var launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        launched = await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
      if (!launched && mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text('Could not open $fallbackLabel ($url)')),
          );
      }
    } on MissingPluginException {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text(
                'Please stop the app and do a full rebuild (flutter run) for url_launcher.',
              ),
            ),
          );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text('Could not open $fallbackLabel: $e')),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppHomeColors.background,
        body: switch (_selectedNavIndex) {
          0 => _buildHomeContent(),
          1 => const MoneyScreen(),
          _ => const ProfileScreen(),
        },
        bottomNavigationBar: HomeBottomNav(
          selectedIndex: _selectedNavIndex,
          onTap: (index) => setState(() => _selectedNavIndex = index),
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeroHeader(
            searchController: _searchController,
            onSearchChanged: (value) => setState(() => _searchQuery = value),
            onSearchTap: _openSearchScreen,
            onProfileTap: () => setState(() => _selectedNavIndex = 2),
            onApplyTap: () => _showDemoMessage(' Apply for loans'),
          ),
          const SizedBox(height: 18),
          QuickActionsSection(
            actions: AppHomeDummyData.quickActions,
            chips: AppHomeDummyData.featureChips,
            onActionTap: (action) {
              final cleanLabel = action.label.replaceAll('\n', ' ');
              if (action.opensRecharge) {
                _openRechargeScreen();
              } else if (cleanLabel == 'Scan any QR code') {
                _openScannerScreen();
              } else if (cleanLabel == 'Pay anyone') {
                _openPayAnyoneScreen();
              } else if (cleanLabel == 'Bank transfer') {
                _openBankTransferScreen();
              } else {
                _showDemoMessage(' $cleanLabel');
              }
            },
            onChipTap: (chip) {
              if (chip.title == 'Bank balance') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => CheckBalancePinScreen(
                      account: MoneyDummyData.accounts.first,
                    ),
                  ),
                );
              } else if (chip.title == 'Transactions') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const TransactionHistoryScreen(),
                  ),
                );
              } else if (chip.title == 'Rewards') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const RewardsScreen(),
                  ),
                );
              } else {
                _showDemoMessage(' ${chip.title} (${chip.subtitle})');
              }
            },
          ),
          const SizedBox(height: 26),
          AvatarGridSection(
            title: 'People',
            items: _filteredPeople,
            onItemTap: (person) {
              if (person.name == 'Self transfer') {
                _openBankTransferScreen(initialTabIndex: 1);
              } else if (person.isMore) {
                setState(() => _showAllPeople = !_showAllPeople);
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => ChatScreen(
                      contactName: person.name,
                      initial: person.initial ?? person.name[0],
                      avatarColor: person.bgColor ?? const Color(0xFF005B4F),
                    ),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: 24),
          BillsRechargesSection(
            brands: AppHomeDummyData.billBrands,
            shortcuts: AppHomeDummyData.billShortcuts,
            onManageTap: _openRechargeScreen,
            onBrandTap: (brand) => _openWebsite(brand.url, brand.name),
            onShortcutTap: (shortcut) {
              if (shortcut.opensRecharge) {
                _openRechargeScreen();
              } else {
                _showDemoMessage('${shortcut.label.replaceAll('\n', ' ')}');
              }
            },
          ),
          const SizedBox(height: 24),
          AvatarGridSection(
            title: 'Businesses',
            actionLabel: 'Explore',
            onActionTap: () => _showDemoMessage(' Explore businesses'),
            items: _visibleBusinesses,
            onItemTap: (business) {
              if (business.isMore) {
                setState(() => _showAllBusinesses = !_showAllBusinesses);
              } else {
                _openWebsite(business.url, business.name);
              }
            },
          ),
          const SizedBox(height: 24),
          HomeLowerSections(
            offers: AppHomeDummyData.offerShortcuts,
            onItemTap: (label) {
              if (label == 'Subscriptions') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) =>
                        const GiftCardsScreen(initialTabIndex: 0),
                  ),
                );
              } else if (label == 'Gift cards') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) =>
                        const GiftCardsScreen(initialTabIndex: 1),
                  ),
                );
              } else if (label == 'Rewards') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const RewardsScreen(),
                  ),
                );
              } else if (label == 'Offers') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const OffersScreen(),
                  ),
                );
              } else if (label == 'Referrals' || label == 'Invite & earn') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const ReferralsScreen(),
                  ),
                );
              } else if (label == 'Transaction history') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const TransactionHistoryScreen(),
                  ),
                );
              } else if (label == 'Check bank balance') {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => CheckBalancePinScreen(
                      account: MoneyDummyData.accounts.first,
                    ),
                  ),
                );
              } else {
                _showDemoMessage(' $label');
              }
            },
          ),
        ],
      ),
    );
  }
}
