import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../shared/demo_alert.dart';
import 'upi_pin_screen.dart';

/// Clean amount-entry screen with generous tap target and  indicator.
class MoneyTransferScreen extends StatefulWidget {
  const MoneyTransferScreen({
    super.key,
    required this.recipientName,
    this.phoneNumber = '+91 80876 52723',
    this.initial = 'D',
    this.avatarColor = const Color(0xFF0B57D0),
  });

  final String recipientName;
  final String phoneNumber;
  final String initial;
  final Color avatarColor;

  @override
  State<MoneyTransferScreen> createState() => _MoneyTransferScreenState();
}

class _MoneyTransferScreenState extends State<MoneyTransferScreen> {
  final TextEditingController _amountController = TextEditingController();
  final FocusNode _amountFocusNode = FocusNode();
  final TextEditingController _noteController = TextEditingController();

  static const int _maxAmount = 100000;
  String? _limitMessage;

  bool get _hasValidAmount {
    final value = int.tryParse(_amountController.text.trim()) ?? 0;
    return value > 0 && value <= _maxAmount;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _amountFocusNode.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _focusAmount() {
    if (_amountFocusNode.hasFocus) {
      // Re-attach the text input connection if the OS/simulator hid the keyboard
      // while the FocusNode stayed focused.
      _amountFocusNode.unfocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _amountFocusNode.requestFocus();
          SystemChannels.textInput.invokeMethod<void>('TextInput.show');
        }
      });
    } else {
      _amountFocusNode.requestFocus();
      SystemChannels.textInput.invokeMethod<void>('TextInput.show');
    }
  }

  double _measureAmountWidth(BuildContext context, String text) {
    final displayText = text.isEmpty ? '0' : text;
    final painter = TextPainter(
      text: TextSpan(
        text: displayText,
        style: TextStyle(
          fontSize: 48,
          fontWeight: text.isEmpty ? FontWeight.w400 : FontWeight.w500,
          height: 1.08,
        ),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    // Extra room for caret & glyph overhangs so digits never clip.
    return (painter.width + 18).clamp(48.0, 260.0);
  }

  Future<void> _proceed() async {
    final amount = _amountController.text.trim();
    final value = int.tryParse(amount) ?? 0;
    if (value <= 0) {
      showDemoAlert(context, 'Enter valid amount');
      return;
    }
    if (value > _maxAmount) {
      setState(() => _limitMessage = 'Maximum ₹1,00,000 allowed');
      return;
    }
    final navigator = Navigator.of(context);
    final currentRoute = ModalRoute.of(context);
    final failedAmount = await navigator.push<String>(
      MaterialPageRoute<String>(
        builder: (context) => UpiPinScreen(
          recipientName: widget.recipientName,
          amount: amount,
          phoneNumber: widget.phoneNumber,
          initial: widget.initial,
          avatarColor: widget.avatarColor,
        ),
      ),
    );
    if (mounted &&
        (currentRoute?.isActive ?? false) &&
        navigator.canPop() &&
        failedAmount != null) {
      navigator.pop(failedAmount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Color(0xFF1F1F1F)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            onPressed: () => showDemoAlert(context, 'Report issue'),
            icon: const Icon(
              Icons.report_gmailerrorred_outlined,
              color: Color(0xFF1F1F1F),
            ),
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
          const Spacer(flex: 2),
          // Contact Avatar with soft shadow
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: widget.avatarColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.avatarColor.withValues(alpha: 0.30),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              widget.initial,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Paying ${widget.recipientName}',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 5),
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
                'recipient: ${widget.recipientName}',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF444746),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            widget.phoneNumber,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF5F6368)),
          ),
          const SizedBox(height: 28),
          // Generous full-width tap zone around the centered ₹ 0 input
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _focusAmount,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    '₹',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _amountController,
                      builder: (context, value, child) {
                        return SizedBox(
                          width: _measureAmountWidth(context, value.text),
                          child: child,
                        );
                      },
                      child: TextField(
                        controller: _amountController,
                        focusNode: _amountFocusNode,
                        autofocus: true,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                          _MaxAmountFormatter(
                            maxAmount: _maxAmount,
                            onLimitExceeded: () {
                              if (_limitMessage == null && mounted) {
                                setState(
                                  () => _limitMessage =
                                      'Maximum ₹1,00,000 allowed',
                                );
                              }
                            },
                          ),
                        ],
                        onChanged: (_) {
                          if (_limitMessage != null) {
                            setState(() => _limitMessage = null);
                          }
                        },
                        onSubmitted: (_) => _proceed(),
                        textAlign: TextAlign.left,
                        cursorColor: const Color(0xFF0B57D0),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1F1F1F),
                          height: 1.08,
                        ),
                        decoration: const InputDecoration(
                          hintText: '0',
                          hintStyle: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFFBDC1C6),
                            height: 1.08,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_limitMessage != null) ...[
            const SizedBox(height: 6),
            Text(
              _limitMessage!,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFFB3261E),
              ),
            ),
          ],
          const SizedBox(height: 14),
          // Clean rounded note pill
          IntrinsicWidth(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 112, maxWidth: 220),
              child: TextField(
                controller: _noteController,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF1F1F1F),
                ),
                decoration: InputDecoration(
                  hintText: 'Add a note',
                  hintStyle: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF5F6368),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF2F5FA),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          const Spacer(flex: 3),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
              child: Align(
                alignment: Alignment.centerRight,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _amountController,
                  builder: (context, _, _) {
                    final canProceed = _hasValidAmount;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: canProceed
                            ? const Color(0xFF0B57D0)
                            : const Color(0xFFE1E5EC),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: canProceed
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFF0B57D0,
                                  ).withValues(alpha: 0.30),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _proceed,
                          borderRadius: BorderRadius.circular(16),
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            color: canProceed
                                ? Colors.white
                                : const Color(0xFF8C929C),
                            size: 26,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MaxAmountFormatter extends TextInputFormatter {
  _MaxAmountFormatter({required this.maxAmount, required this.onLimitExceeded});

  final int maxAmount;
  final VoidCallback onLimitExceeded;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final parsed = int.tryParse(newValue.text);
    if (parsed == null) return oldValue;
    if (parsed > maxAmount) {
      onLimitExceeded();
      return oldValue;
    }
    return newValue;
  }
}
