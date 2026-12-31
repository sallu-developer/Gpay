import 'dart:async';

import 'package:flutter/material.dart';

import 'payment_failed_screen.dart';

/// Transferring status screen matching Transferring.png.
class TransferringScreen extends StatefulWidget {
  const TransferringScreen({
    super.key,
    required this.recipientName,
    required this.amount,
    required this.phoneNumber,
    required this.initial,
    required this.avatarColor,
  });

  final String recipientName;
  final String amount;
  final String phoneNumber;
  final String initial;
  final Color avatarColor;

  @override
  State<TransferringScreen> createState() => _TransferringScreenState();
}

class _TransferringScreenState extends State<TransferringScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1400), () async {
      if (!mounted) return;
      final navigator = Navigator.of(context);
      final currentRoute = ModalRoute.of(context);
      final failedAmount = await navigator.push<String>(
        MaterialPageRoute<String>(
          builder: (context) => PaymentFailedScreen(
            recipientName: widget.recipientName,
            amount: widget.amount,
          ),
        ),
      );
      if (mounted &&
          (currentRoute?.isActive ?? false) &&
          navigator.canPop() &&
          failedAmount != null) {
        navigator.pop(failedAmount);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Color(0xFF1F1F1F)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const Spacer(flex: 2),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: widget.avatarColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              widget.initial,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Paying ${widget.recipientName}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.verified_user_rounded,
                size: 16,
                color: Color(0xFF146C2E),
              ),
              const SizedBox(width: 5),
              Text(
                ' recipient: ${widget.recipientName}',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF444746),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            widget.phoneNumber,
            style: const TextStyle(fontSize: 12, color: Color(0xFF5F6368)),
          ),
          const SizedBox(height: 22),
          Text(
            '₹ ${widget.amount}',
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const Spacer(flex: 3),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 14,
                  offset: Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.6,
                      color: Color(0xFF0B57D0),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Transferring ₹ ${widget.amount} ()...',
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F1F1F),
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
