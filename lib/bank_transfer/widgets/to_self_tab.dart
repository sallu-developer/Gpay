import 'package:flutter/material.dart';

class _SelfBankAccount {
  const _SelfBankAccount({
    required this.id,
    required this.name,
    required this.masked,
    required this.type,
  });

  final String id;
  final String name;
  final String masked;
  final String type;
}

/// "To self" tab inside Bank transfer screen with expandable From & To account pickers.
class ToSelfTab extends StatefulWidget {
  const ToSelfTab({
    super.key,
    required this.onAddBank,
    required this.onNext,
  });

  final VoidCallback onAddBank;
  final void Function(String fromAccount, String toAccount) onNext;

  @override
  State<ToSelfTab> createState() => _ToSelfTabState();
}

class _ToSelfTabState extends State<ToSelfTab> {
  static const List<_SelfBankAccount> _accounts = [
    _SelfBankAccount(
      id: 'axis',
      name: 'Axis Bank',
      masked: '••••6490',
      type: 'Savings account',
    ),
  ];

  String _fromId = 'axis';
  String _toId = 'axis';
  bool _fromExpanded = true;
  bool _toExpanded = false;

  _SelfBankAccount _byId(String id) =>
      _accounts.firstWhere((acc) => acc.id == id, orElse: () => _accounts.first);

  @override
  Widget build(BuildContext context) {
    final fromAccount = _byId(_fromId);
    final toAccount = _byId(_toId);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 22, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Self transfer',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _SectionToggleHeader(
                  label: 'Select bank account to transfer from',
                  expanded: _fromExpanded,
                  onTap: () => setState(() => _fromExpanded = !_fromExpanded),
                ),
                if (_fromExpanded) ...[
                  ..._accounts.map(
                    (account) => _BankRadioTile(
                      account: account,
                      selected: _fromId == account.id,
                      onTap: () => setState(() => _fromId = account.id),
                    ),
                  ),
                  _AddBankRow(onTap: widget.onAddBank),
                ] else
                  _BankRadioTile(
                    account: fromAccount,
                    selected: true,
                    onTap: () => setState(() => _fromExpanded = true),
                  ),
                const SizedBox(height: 10),
                const Divider(height: 1, color: Color(0xFFE0E3EB)),
                const SizedBox(height: 14),
                _SectionToggleHeader(
                  label: 'Select bank account to transfer to',
                  expanded: _toExpanded,
                  onTap: () => setState(() => _toExpanded = !_toExpanded),
                ),
                if (_toExpanded)
                  ..._accounts.map(
                    (account) => _BankRadioTile(
                      account: account,
                      selected: _toId == account.id,
                      onTap: () => setState(() => _toId = account.id),
                    ),
                  )
                else
                  _BankRadioTile(
                    account: toAccount,
                    selected: true,
                    onTap: () => setState(() => _toExpanded = true),
                  ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                onPressed: () => widget.onNext(
                  '${fromAccount.name} ${fromAccount.masked}',
                  '${toAccount.name} ${toAccount.masked}',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0B57D0),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: const Text('Next'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionToggleHeader extends StatelessWidget {
  const _SectionToggleHeader({
    required this.label,
    required this.expanded,
    required this.onTap,
  });

  final String label;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1F1F1F),
                ),
              ),
            ),
            Icon(
              expanded
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: const Color(0xFF444746),
            ),
          ],
        ),
      ),
    );
  }
}

class _BankRadioTile extends StatelessWidget {
  const _BankRadioTile({
    required this.account,
    required this.selected,
    required this.onTap,
  });

  final _SelfBankAccount account;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            _BankLogoCard(bankId: account.id),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${account.name} ${account.masked}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F1F1F),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    account.type,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF5F6368),
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                size: 24,
                color: Color(0xFF0B57D0),
              )
            else
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFC4C7C5),
                    width: 1.4,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BankLogoCard extends StatelessWidget {
  const _BankLogoCard({required this.bankId});

  final String bankId;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE0E3EB), width: 1.2),
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Image.asset(
          'assets/images/axis_bank.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _AddBankRow extends StatelessWidget {
  const _AddBankRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            CustomPaint(
              painter: const _DashedRectPainter(color: Color(0xFF1A73E8)),
              child: const SizedBox(
                width: 62,
                height: 44,
                child: Icon(
                  Icons.account_balance_rounded,
                  size: 22,
                  color: Color(0xFF0B57D0),
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Text(
              'Add bank account',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF0B57D0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  const _DashedRectPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(6),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      const dashLength = 4.5;
      const gapLength = 3.5;
      while (distance < metric.length) {
        final end = (distance + dashLength).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRectPainter oldDelegate) =>
      oldDelegate.color != color;
}
