import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../profile_screen/profile_models.dart';
import '../scanner_screen/scanner_screen.dart';
import '../shared/demo_alert.dart';

/// "My QR code" screen opened from Profile ("You") or ScannerScreen.
class MyQrScreen extends StatefulWidget {
  const MyQrScreen({super.key});

  @override
  State<MyQrScreen> createState() => _MyQrScreenState();
}

class _MyQrScreenState extends State<MyQrScreen> {
  static const List<({String id, String label})> _banks = [
    (id: 'axis', label: 'Axis Bank 6490'),
  ];

  int _selectedBankIndex = 0;

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  Future<void> _copyUpiId() async {
    await Clipboard.setData(const ClipboardData(text: ProfileDummyData.upiId));
    if (mounted) {
      _showMessage('Copied UPI ID: ${ProfileDummyData.upiId}');
    }
  }

  void _showBankPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Text(
                  'Select receiving account',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F1F1F),
                  ),
                ),
              ),
              ...List.generate(_banks.length, (index) {
                final bank = _banks[index];
                final isSelected = index == _selectedBankIndex;
                return ListTile(
                  leading: _MiniBankBadge(bankId: bank.id),
                  title: Text(bank.label),
                  trailing: isSelected
                      ? const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF0B57D0),
                        )
                      : null,
                  onTap: () {
                    setState(() => _selectedBankIndex = index);
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  void _openScanner() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const ScannerScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeBank = _banks[_selectedBankIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showMessage(' Download QR code'),
            icon: const Icon(
              Icons.download_outlined,
              color: Color(0xFF1F1F1F),
              size: 24,
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF1F1F1F)),
            onSelected: (value) => _showMessage('$value'),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Get help', child: Text('Get help')),
              PopupMenuItem(
                value: 'Send feedback',
                child: Text('Send feedback'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F8FC),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFF7D5A50),
                                      Color(0xFF2B1B17),
                                    ],
                                  ),
                                ),
                                child: const Icon(
                                  Icons.person,
                                  size: 20,
                                  color: Color(0xFFF3D7C8),
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                ProfileDummyData.userName,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF1F1F1F),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          Container(
                            width: 236,
                            height: 236,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                const CustomPaint(
                                  size: Size.square(208),
                                  painter: _QrMatrixPainter(),
                                ),
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(5),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/logo.jpg',
                                      width: 38,
                                      height: 38,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Scan to pay with any UPI app',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1F1F1F),
                            ),
                          ),
                          const SizedBox(height: 18),
                          InkWell(
                            onTap: _showBankPicker,
                            borderRadius: BorderRadius.circular(10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _MiniBankBadge(bankId: activeBank.id),
                                  const SizedBox(width: 10),
                                  Text(
                                    activeBank.label,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1F1F1F),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    size: 18,
                                    color: Color(0xFF444746),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          InkWell(
                            onTap: _copyUpiId,
                            borderRadius: BorderRadius.circular(8),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'UPI ID: ${ProfileDummyData.upiId}',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: Color(0xFF1F1F1F),
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    Icons.copy_rounded,
                                    size: 16,
                                    color: Color(0xFF444746),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        const Text(
                          'Want to join UPI Circle?',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF444746),
                          ),
                        ),
                        InkWell(
                          onTap: () => _showMessage('Switch QR'),
                          child: const Text(
                            'Switch QR',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF0B57D0),
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFF0B57D0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _openScanner,
                        icon: const Icon(
                          Icons.qr_code_scanner_rounded,
                          size: 18,
                        ),
                        label: const Text('Open scanner'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF0B57D0),
                          side: const BorderSide(color: Color(0xFF747775)),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 11,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        onPressed: () => _showMessage('Share QR code'),
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text('Share QR code'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF0B57D0),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 11,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'POWERED BY',
                    style: TextStyle(
                      fontSize: 7.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.6,
                      color: Color(0xFF5F6368),
                    ),
                  ),
                  const Text(
                    'UPI',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF3C4043),
                      height: 1.0,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const Text(
                    'PAYMENT INTERFACE',
                    style: TextStyle(
                      fontSize: 6.5,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                      color: Color(0xFF5F6368),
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

class _MiniBankBadge extends StatelessWidget {
  const _MiniBankBadge({required this.bankId});

  final String bankId;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: const Color(0xFFE0E3EB)),
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Image.asset('assets/images/axis_bank.png', fit: BoxFit.contain),
      ),
    );
  }
}

/// Crisp deterministic QR-style pattern drawn via CustomPaint (visual  placeholder).
class _QrMatrixPainter extends CustomPainter {
  const _QrMatrixPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const grid = 25;
    final cell = size.width / grid;
    final paint = Paint()..color = const Color(0xFF111111);

    void drawFinder(int r0, int c0) {
      for (int r = 0; r < 7; r++) {
        for (int c = 0; c < 7; c++) {
          final isOuter = r == 0 || r == 6 || c == 0 || c == 6;
          final isInner = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          if (isOuter || isInner) {
            canvas.drawRect(
              Rect.fromLTWH(
                (c0 + c) * cell,
                (r0 + r) * cell,
                cell + 0.3,
                cell + 0.3,
              ),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, grid - 7);
    drawFinder(grid - 7, 0);

    bool inFinderZone(int r, int c) {
      final topLeft = r < 8 && c < 8;
      final topRight = r < 8 && c >= grid - 8;
      final bottomLeft = r >= grid - 8 && c < 8;
      final centerCutout = r >= 9 && r <= 15 && c >= 9 && c <= 15;
      return topLeft || topRight || bottomLeft || centerCutout;
    }

    for (int r = 0; r < grid; r++) {
      for (int c = 0; c < grid; c++) {
        if (inFinderZone(r, c)) continue;
        // Deterministic pseudo-random pattern so the QR looks sharp and stable.
        final hash = ((r * 37) ^ (c * 17) ^ ((r + c) * 13)) % 11;
        if (hash == 0 ||
            hash == 2 ||
            hash == 4 ||
            hash == 5 ||
            hash == 7 ||
            hash == 9) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell + 0.25, cell + 0.25),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
