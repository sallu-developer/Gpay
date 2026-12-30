import 'package:flutter/material.dart';

/// "To others" tab inside Bank transfer screen.
class ToOthersTab extends StatefulWidget {
  const ToOthersTab({
    super.key,
    required this.onContinue,
    required this.onSearchIfsc,
    required this.onRecentTap,
  });

  final void Function(String accountNumber, String ifscCode) onContinue;
  final VoidCallback onSearchIfsc;
  final ValueChanged<String> onRecentTap;

  @override
  State<ToOthersTab> createState() => _ToOthersTabState();
}

class _ToOthersTabState extends State<ToOthersTab> {
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _ifscController = TextEditingController();

  bool get _canContinue =>
      _accountController.text.trim().isNotEmpty &&
      _ifscController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _accountController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Receiver's bank details",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _accountController,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 15.5),
            decoration: InputDecoration(
              hintText: 'Bank account number',
              hintStyle: const TextStyle(color: Color(0xFF5F6368)),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFF747775)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFF747775)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(
                  color: Color(0xFF0B57D0),
                  width: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ifscController,
            onChanged: (_) => setState(() {}),
            textCapitalization: TextCapitalization.characters,
            style: const TextStyle(fontSize: 15.5),
            decoration: InputDecoration(
              hintText: 'IFSC code',
              hintStyle: const TextStyle(color: Color(0xFF5F6368)),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              suffixIcon: TextButton(
                onPressed: widget.onSearchIfsc,
                child: const Text(
                  'search for IFSC',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF0B57D0),
                  ),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFF747775)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFF747775)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(
                  color: Color(0xFF0B57D0),
                  width: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              onPressed: _canContinue
                  ? () => widget.onContinue(
                      _accountController.text.trim(),
                      _ifscController.text.trim(),
                    )
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF0B57D0),
                disabledBackgroundColor: const Color(0xFFEBECEE),
                disabledForegroundColor: const Color(0xFFB3B6BA),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('Continue'),
            ),
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'This information will be saved as per Pay Terms of Service\nand Privacy Policy',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.4,
                color: Color(0xFF5F6368),
              ),
            ),
          ),
          const SizedBox(height: 36),
          const Text(
            'Recent transfers',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F1F1F),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _RecentTransferAvatar(
                label: 'BOI',
                initial: 'B',
                bgColor: const Color(0xFFC2185B),
                onTap: () => widget.onRecentTap('BOI'),
              ),
              const SizedBox(width: 24),
              _RecentTransferAvatar(
                label: 'Dad',
                initial: 'D',
                bgColor: const Color(0xFF0B57D0),
                onTap: () => widget.onRecentTap('Dad'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentTransferAvatar extends StatelessWidget {
  const _RecentTransferAvatar({
    required this.label,
    required this.initial,
    required this.bgColor,
    required this.onTap,
  });

  final String label;
  final String initial;
  final Color bgColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE0E3EB), width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(
                initial,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1F1F1F),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
