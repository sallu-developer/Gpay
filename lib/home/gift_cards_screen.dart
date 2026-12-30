import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'home_colors.dart';

/// Clean Subscriptions & Gift Cards screen with stylized brand badges.
class GiftCardsScreen extends StatelessWidget {
  const GiftCardsScreen({super.key, this.initialTabIndex = 0});

  final int initialTabIndex;

  static const _subscriptions = [
    (
      name: 'Netflix',
      subtitle: 'OTT streaming • Monthly plans from ₹149',
      brandKey: 'netflix',
      url: 'https://www.netflix.com/in/',
    ),
    (
      name: 'HBO',
      subtitle: 'Movies & series • Sample cashback 30%',
      brandKey: 'hbo',
      url: 'https://www.hbo.com',
    ),
    (
      name: 'Amazon Prime',
      subtitle: 'Shopping, video & music • Annual ₹1,499',
      brandKey: 'prime',
      url: 'https://www.amazon.in/amazonprime',
    ),
    (
      name: 'JioCinema',
      subtitle: 'Sports & entertainment plans',
      brandKey: 'jio',
      url: 'https://www.jio.com',
    ),
  ];

  static const _giftCards = [
    (
      name: 'Amazon Pay Gift Card',
      subtitle: 'Instant e-gift voucher • Up to 2% cashback ()',
      brandKey: 'amazon',
      url: 'https://www.amazon.in/gift-card-store/b?ie=UTF8&node=3704982031',
    ),
    (
      name: 'Flipkart Gift Card',
      subtitle: 'Valid on electronics, fashion & more',
      brandKey: 'flipkart',
      url: 'https://www.flipkart.com/the-gift-card-store',
    ),
    (
      name: 'Myntra Gift Card',
      subtitle: 'Fashion & lifestyle e-voucher',
      brandKey: 'myntra',
      url: 'https://www.myntra.com/giftcard',
    ),
    (
      name: 'Swiggy Money Voucher',
      subtitle: 'Food delivery & Instamart orders',
      brandKey: 'swiggy',
      url: 'https://www.swiggy.com',
    ),
    (
      name: 'Zomato Gift Card',
      subtitle: 'Dining & online delivery orders',
      brandKey: 'zomato',
      url: 'https://www.zomato.com',
    ),
  ];

  Future<void> _openUrl(BuildContext context, String url, String name) async {
    final uri = Uri.parse(url);
    try {
      var ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        ok = await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('Could not open $name')));
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('Could not open $name')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialTabIndex.clamp(0, 1),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
          title: const Text(
            'Gift cards & more',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppHomeColors.textPrimary,
            ),
          ),
          bottom: const TabBar(
            labelColor: AppHomeColors.primaryBlue,
            unselectedLabelColor: AppHomeColors.textSecondary,
            indicatorColor: AppHomeColors.primaryBlue,
            tabs: [
              Tab(text: 'Subscriptions'),
              Tab(text: 'Gift cards'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(context, _subscriptions, 'View plan'),
            _buildList(context, _giftCards, 'Open'),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<({String name, String subtitle, String brandKey, String url})> items,
    String actionLabel,
  ) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        return Material(
          color: AppHomeColors.cardSurface,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            onTap: () => _openUrl(context, item.url, item.name),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  _BrandTileIcon(brandKey: item.brandKey),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppHomeColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.subtitle,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppHomeColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    actionLabel,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppHomeColors.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BrandTileIcon extends StatelessWidget {
  const _BrandTileIcon({required this.brandKey});

  final String brandKey;

  @override
  Widget build(BuildContext context) {
    switch (brandKey) {
      case 'netflix':
        return Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF141414),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'NETFLIX',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE50914),
                letterSpacing: 0.3,
              ),
            ),
          ),
        );

      case 'hbo':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const Text(
            'HBO',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
        );

      case 'prime':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF00A8E1),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'prime',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 0.95,
                ),
              ),
              Icon(
                Icons.arrow_right_alt_rounded,
                size: 16,
                color: Colors.white,
              ),
            ],
          ),
        );

      case 'jio':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppHomeColors.borderLight),
          ),
          alignment: Alignment.center,
          child: Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Color(0xFFD9232A),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'Jio',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        );

      case 'amazon':
        return Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppHomeColors.borderLight),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'amazon',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF232F3E),
                    height: 0.95,
                  ),
                ),
              ),
              Icon(
                Icons.trending_flat_rounded,
                size: 14,
                color: Color(0xFFFF9900),
              ),
            ],
          ),
        );

      case 'flipkart':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF2874F0),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const Text(
            'f',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              color: Color(0xFFFFE500),
              height: 0.95,
            ),
          ),
        );

      case 'myntra':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppHomeColors.borderLight),
          ),
          alignment: Alignment.center,
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFFF3F6C), Color(0xFFFF905A), Color(0xFFF1266F)],
            ).createShader(bounds),
            child: const Text(
              'M',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        );

      case 'swiggy':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFFC8019),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.location_on_rounded,
            size: 27,
            color: Colors.white,
          ),
        );

      case 'zomato':
      default:
        return Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFE23744),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'zomato',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                color: Colors.white,
                letterSpacing: -0.3,
              ),
            ),
          ),
        );
    }
  }
}
