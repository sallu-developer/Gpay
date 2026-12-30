import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../mobile_recharge/mobile_recharge_screen.dart';
import '../shared/demo_alert.dart';
import 'home_colors.dart';
import 'home_models.dart';
import 'widgets/checklist_section.dart';
import 'widgets/home_bottom_nav.dart';
import 'widgets/payment_categories_grid.dart';
import 'widgets/promo_banner_carousel.dart';
import 'widgets/sms_reminder_card.dart';
import 'widgets/suggestions_section.dart';

/// Bills & Recharges screen (opened when tapping "Mobile recharge" or "Manage" on Home).
class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key, this.showBottomNav = false});

  final bool showBottomNav;

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ChecklistItem> get _filteredChecklist {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return HomeDummyData.checklist;
    return HomeDummyData.checklist.where((item) {
      return item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.detail.toLowerCase().contains(query);
    }).toList();
  }

  List<PaymentCategoryItem> get _filteredCategories {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return HomeDummyData.categories;
    return HomeDummyData.categories.where((category) {
      final cleanLabel = category.label.replaceAll('\n', ' ').toLowerCase();
      return cleanLabel.contains(query);
    }).toList();
  }

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: HomeColors.background,
      ),
      child: Scaffold(
        backgroundColor: HomeColors.background,
        body: SafeArea(
          bottom: !widget.showBottomNav,
          child: _selectedNavIndex == 0 || !widget.showBottomNav
              ? _buildRechargeContent()
              : _buildPlaceholderTab(),
        ),
        bottomNavigationBar: widget.showBottomNav
            ? HomeBottomNav(
                selectedIndex: _selectedNavIndex,
                onTap: (index) => setState(() => _selectedNavIndex = index),
              )
            : null,
      ),
    );
  }

  Widget _buildRechargeContent() {
    return Column(
      children: [
        _buildTopSearchBar(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 10, bottom: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PromoBannerCarousel(
                  items: HomeDummyData.banners,
                  onBannerTap: (banner) => _showMessage('${banner.title}'),
                ),
                const SizedBox(height: 22),
                ChecklistSection(
                  items: _filteredChecklist,
                  onAddNew: () => _showMessage('Add new biller'),
                  onViewAll: () => _showMessage('View all checklist items'),
                  onItemTap: (item) => _showMessage('Selected ${item.title}'),
                ),
                const SizedBox(height: 20),
                SmsReminderCard(
                  onTryNow: () => _showMessage('SMS bill reminder setup'),
                ),
                const SizedBox(height: 24),
                PaymentCategoriesGrid(
                  categories: _filteredCategories,
                  onViewAll: () => _showMessage('View all payment categories'),
                  onCategoryTap: (category) {
                    final clean = category.label.replaceAll('\n', ' ');
                    if (clean == 'Mobile recharge') {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => const MobileRechargeScreen(),
                        ),
                      );
                    } else {
                      _showMessage('$clean');
                    }
                  },
                ),
                const SizedBox(height: 26),
                SuggestionsSection(
                  items: HomeDummyData.suggestions,
                  onSuggestionTap: (item) =>
                      _showMessage('${item.label.replaceAll('\n', ' ')}'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (_searchQuery.isNotEmpty) {
                _searchController.clear();
                setState(() => _searchQuery = '');
              } else if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                _showMessage('Back pressed');
              }
            },
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: HomeColors.textPrimary,
              size: 24,
            ),
          ),
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: HomeColors.background,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: HomeColors.borderDark, width: 1.1),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                textInputAction: TextInputAction.search,
                style: const TextStyle(
                  fontSize: 15.5,
                  color: HomeColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search by nickname',
                  hintStyle: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w400,
                    color: HomeColors.textHint,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: HomeColors.textPrimary,
                    size: 22,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 20,
                            color: HomeColors.textSecondary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                ),
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: HomeColors.textPrimary,
              size: 24,
            ),
            onSelected: (value) => _showMessage('$value'),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Refresh', child: Text('Refresh')),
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

  Widget _buildPlaceholderTab() {
    final isMoneyTab = _selectedNavIndex == 1;
    final title = isMoneyTab ? 'Money' : 'You';
    final icon = isMoneyTab
        ? Icons.currency_rupee_rounded
        : Icons.person_outline_rounded;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: HomeColors.surfaceTint,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: HomeColors.primaryBlue),
            ),
            const SizedBox(height: 16),
            Text(
              '$title screen',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: HomeColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Share the design for this screen whenever you are ready.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: HomeColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
