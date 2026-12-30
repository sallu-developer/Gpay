import 'package:flutter/material.dart';

import '../recharge_screen/home_models.dart';
import '../recharge_screen/widgets/promo_banner_carousel.dart';
import '../shared/demo_alert.dart';

/// Mobile recharge number entry screen matching Mobile recharge.png.
class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Mobile recharge',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1F1F1F),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
            onSelected: (value) => showDemoAlert(context, value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Get help', child: Text('Get help')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 6, bottom: 28),
        children: [
          PromoBannerCarousel(
            items: [HomeDummyData.banners.first],
            onBannerTap: (item) => showDemoAlert(context, item.title),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Enter mobile number',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(
                          fontSize: 19,
                          letterSpacing: 0.4,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(left: 14, right: 8),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('🇮🇳', style: TextStyle(fontSize: 20)),
                                SizedBox(width: 8),
                                Text(
                                  '+91',
                                  style: TextStyle(
                                    fontSize: 19,
                                    color: Color(0xFF1F1F1F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          prefixIconConstraints: const BoxConstraints(),
                          hintText: '00000 00000',
                          hintStyle: const TextStyle(
                            fontSize: 19,
                            color: Color(0xFF747775),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFF3C4043),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFF0B57D0),
                              width: 1.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      onPressed: () => showDemoAlert(context, 'Select contact'),
                      icon: const Icon(
                        Icons.person_rounded,
                        color: Color(0xFF0B57D0),
                        size: 26,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Ensure this is a valid mobile number',
                  style: TextStyle(fontSize: 12, color: Color(0xFF5F6368)),
                ),
                const SizedBox(height: 26),
                const Text(
                  'My recharges',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                _RechargeRow(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFE0E3EB)),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'airtel',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFE40000),
                      ),
                    ),
                  ),
                  title: 'Airtel Prepaid8723',
                  subtitle: '+91 88564 765344',
                  onTap: () => showDemoAlert(context, 'Airtel Prepaid8723'),
                ),
                _RechargeRow(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Color(0xFF5D4037), Color(0xFF211714)],
                      ),
                    ),
                    child: const Icon(Icons.person, color: Colors.white70),
                  ),
                  title: 'Mom',
                  subtitle: '+91 70745 50897',
                  onTap: () => showDemoAlert(context, 'Mom recharge'),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Mobile operators',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 12),
                _RechargeRow(
                  leading: const CircleAvatar(
                    radius: 21,
                    backgroundColor: Color(0xFF0A2885),
                    child: Text(
                      'Jio',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  title: 'Jio Prepaid',
                  onTap: () => showDemoAlert(context, 'Jio Prepaid'),
                ),
                _RechargeRow(
                  leading: const CircleAvatar(
                    radius: 21,
                    backgroundColor: Color(0xFFEE2737),
                    child: Text(
                      'VI',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  title: 'Vi Prepaid',
                  onTap: () => showDemoAlert(context, 'Vi Prepaid'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RechargeRow extends StatelessWidget {
  const _RechargeRow({
    required this.leading,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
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
            leading,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF5F6368),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
