import 'package:flutter/material.dart';

import 'transferring_screen.dart';

/// Sample 4-digit  PIN entry screen matching Select bank account.png.
class UpiPinScreen extends StatefulWidget {
  const UpiPinScreen({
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
  State<UpiPinScreen> createState() => _UpiPinScreenState();
}

class _UpiPinScreenState extends State<UpiPinScreen> {
  String _pin = '';

  void _onKeyTap(String digit) {
    if (_pin.length >= 4) return;
    setState(() => _pin += digit);
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _submit() async {
    if (_pin.length < 4) return;
    final navigator = Navigator.of(context);
    final currentRoute = ModalRoute.of(context);
    final result = await navigator.push<String>(
      MaterialPageRoute<String>(
        builder: (context) => TransferringScreen(
          recipientName: widget.recipientName,
          amount: widget.amount,
          phoneNumber: widget.phoneNumber,
          initial: widget.initial,
          avatarColor: widget.avatarColor,
        ),
      ),
    );
    if (mounted &&
        (currentRoute?.isActive ?? false) &&
        navigator.canPop() &&
        result != null) {
      navigator.pop(result);
    }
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
          'Axis XXXX6490',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F1F1F),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                ' UPI',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0B57D0),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            color: const Color(0xFFF0F4F9),
            child: Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'To:',
                      style: TextStyle(fontSize: 12, color: Color(0xFF5F6368)),
                    ),
                    Text(
                      'Sending:',
                      style: TextStyle(fontSize: 12, color: Color(0xFF5F6368)),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.recipientName,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    Text(
                      '₹ ${widget.amount}.00',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'ENTER ANY 4-DIGIT  PIN',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: Color(0xFF444746),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              final filled = index < _pin.length;
              return Container(
                width: 48,
                height: 38,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF1F1F1F), width: 1.8),
                  ),
                ),
                alignment: Alignment.center,
                child: filled
                    ? Container(
                        width: 11,
                        height: 11,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1F1F1F),
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              );
            }),
          ),
          const SizedBox(height: 28),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4CC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_rounded,
                  color: Color(0xFFE68A00),
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    ' ONLY: Simulated transfer to ${widget.recipientName}. Do not enter a real UPI PIN.',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5A3E00),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Container(
            color: const Color(0xFFF6F8FC),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  _buildKeyRow(['1', '2', '3']),
                  _buildKeyRow(['4', '5', '6']),
                  _buildKeyRow(['7', '8', '9']),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: _onBackspace,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: const Icon(
                            Icons.backspace_outlined,
                            color: Color(0xFF1F1F1F),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: () => _onKeyTap('0'),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: const Text(
                            '0',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1F1F1F),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: _pin.length == 4 ? _submit : null,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 30,
                            color: _pin.length == 4
                                ? const Color(0xFF0B57D0)
                                : const Color(0xFFBFC6D4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyRow(List<String> keys) {
    return Row(
      children: keys
          .map(
            (key) => Expanded(
              child: TextButton(
                onPressed: () => _onKeyTap(key),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Text(
                  key,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
