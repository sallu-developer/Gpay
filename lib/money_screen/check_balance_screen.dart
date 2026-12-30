import 'dart:async';

import 'package:flutter/material.dart';

import 'money_colors.dart';
import 'money_models.dart';

/// Clearly marked  PIN-entry screen for checking a sample bank balance.
/// Does not verify, store, or transmit any entered digits.
class CheckBalancePinScreen extends StatefulWidget {
  const CheckBalancePinScreen({super.key, required this.account});

  final BankAccountItem account;

  @override
  State<CheckBalancePinScreen> createState() => _CheckBalancePinScreenState();
}

class _CheckBalancePinScreenState extends State<CheckBalancePinScreen> {
  String _pin = '';
  bool _isChecking = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onKeyTap(String digit) {
    if (_isChecking || _pin.length >= 4) return;
    setState(() => _pin += digit);
  }

  void _onBackspace() {
    if (_isChecking || _pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _submit() {
    if (_isChecking || _pin.length < 4) return;
    // Clear entered digits immediately; this is strictly a local UI simulation.
    setState(() {
      _pin = '';
      _isChecking = true;
    });
    _timer = Timer(const Duration(milliseconds: 700), () async {
      if (!mounted) return;
      final navigator = Navigator.of(context);
      final revealed = await navigator.push<bool>(
        MaterialPageRoute<bool>(
          builder: (context) => BalanceResultScreen(account: widget.account),
        ),
      );
      if (mounted) {
        navigator.pop(revealed ?? true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final account = widget.account;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        title: Text(
          '${account.name} ${account.maskedNumber}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: MoneyColors.textPrimary,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'UPI',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: MoneyColors.primaryBlue,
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
                      'Checking:',
                      style: TextStyle(
                        fontSize: 12,
                        color: MoneyColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Account:',
                      style: TextStyle(
                        fontSize: 12,
                        color: MoneyColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Bank balance',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: MoneyColors.textPrimary,
                      ),
                    ),
                    Text(
                      account.accountType,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: MoneyColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_isChecking) ...[
            const Spacer(),
            const SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: MoneyColors.primaryBlue,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Fetching balance...',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: MoneyColors.textPrimary,
              ),
            ),
            const Spacer(flex: 2),
          ] else ...[
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    const Text(
                      'ENTER ANY 4-DIGIT PIN',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        color: Color(0xFF444746),
                      ),
                    ),
                    const SizedBox(height: 20),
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
                              bottom: BorderSide(
                                color: MoneyColors.textPrimary,
                                width: 1.8,
                              ),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: filled
                              ? Container(
                                  width: 11,
                                  height: 11,
                                  decoration: const BoxDecoration(
                                    color: MoneyColors.textPrimary,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : null,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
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
                              color: MoneyColors.textPrimary,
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
                                color: MoneyColors.textPrimary,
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
                                  ? MoneyColors.primaryBlue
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
                    color: MoneyColors.textPrimary,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

/// Clearly marked  balance result screen shown after entering a  PIN.
class BalanceResultScreen extends StatelessWidget {
  const BalanceResultScreen({super.key, required this.account});

  final BankAccountItem account;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: MoneyColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(true),
        ),
        title: const Text(
          'Bank balance',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: MoneyColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            const Spacer(flex: 2),
            // Container(
            //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            //   decoration: BoxDecoration(
            //     color: const Color(0xFFFFF4CC),
            //     borderRadius: BorderRadius.circular(14),
            //     border: Border.all(color: const Color(0xFFF5B700)),
            //   ),
            //   child: const Text(
            //     ' BALANCE • SAMPLE DATA ONLY',
            //     style: TextStyle(
            //       fontSize: 10.5,
            //       fontWeight: FontWeight.w800,
            //       letterSpacing: 0.5,
            //       color: Color(0xFF6B4800),
            //     ),
            //   ),
            // ),
            const SizedBox(height: 26),
            Container(
              width: 68,
              height: 68,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: MoneyColors.borderLight, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/axis_bank.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 18),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: MoneyColors.positiveTeal,
                ),
                SizedBox(width: 6),
                Text(
                  'Balance fetched successfully',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: MoneyColors.positiveTeal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              account.Balance,
              style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w600,
                color: MoneyColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Available balance',
              style: TextStyle(fontSize: 13, color: MoneyColors.textSecondary),
            ),
            const SizedBox(height: 26),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 28),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: MoneyColors.cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: MoneyColors.borderLight),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance_outlined,
                    color: MoneyColors.primaryBlue,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${account.name} ${account.maskedNumber}',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                            color: MoneyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          account.accountType,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: MoneyColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 3),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      style: FilledButton.styleFrom(
                        backgroundColor: MoneyColors.primaryBlue,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'PAYMENT INTERFACE',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.6,
                      color: MoneyColors.textSecondary,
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
