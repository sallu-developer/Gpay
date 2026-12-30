import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../qr_screen/my_qr_screen.dart';
import '../shared/demo_alert.dart';

/// Real camera QR Scanner screen that shows the existing alert popup on scan
/// instead of initiating any payment.
class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scanController;
  late final MobileScannerController _cameraController;
  bool _flashOn = false;
  DateTime? _lastScanAlertAt;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _cameraController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      torchEnabled: false,
    );
  }

  @override
  void dispose() {
    _scanController.dispose();
    _cameraController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    showDemoAlert(context, message);
  }

  void _handleBarcodeDetected(BarcodeCapture capture) {
    if (capture.barcodes.isEmpty) return;
    final now = DateTime.now();
    if (_lastScanAlertAt != null &&
        now.difference(_lastScanAlertAt!) <
            const Duration(milliseconds: 2600)) {
      return;
    }
    _lastScanAlertAt = now;
    HapticFeedback.mediumImpact();
    // Do not read, store, or process the scanned QR payload.
    showDemoAlert(context, 'QR scan');
  }

  Future<void> _toggleFlash() async {
    try {
      await _cameraController.toggleTorch();
      if (mounted) setState(() => _flashOn = !_flashOn);
    } catch (_) {
      // Simulator or devices without torch gracefully fall back to visual toggle.
      if (mounted) setState(() => _flashOn = !_flashOn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final boxSize = (size.width * 0.74).clamp(240.0, 300.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF141414),
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Live camera preview with graceful fallback for simulators/denied access.
            MobileScanner(
              controller: _cameraController,
              onDetect: _handleBarcodeDetected,
              errorBuilder: (context, error) => _buildFallbackBackground(),
              placeholderBuilder: (context) => _buildFallbackBackground(),
            ),
            // Subtle dark scrim so overlay icons & brackets stay crisp.
            IgnorePointer(
              child: ColoredBox(color: Colors.black.withValues(alpha: 0.18)),
            ),

            // Viewfinder + gallery button centered above the bottom sheet.
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildTopBar(),
                  const Spacer(flex: 2),
                  _buildViewfinder(boxSize),
                  const SizedBox(height: 22),
                  _buildGalleryButton(),
                  const Spacer(flex: 4),
                  _buildBottomSheet(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 4, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(
              Icons.close_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: _toggleFlash,
            icon: Icon(
              _flashOn
                  ? Icons.flashlight_on_rounded
                  : Icons.flashlight_off_outlined,
              color: _flashOn ? const Color(0xFFFFD54F) : Colors.white,
              size: 24,
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => const MyQrScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.qr_code_2_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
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
    );
  }

  Widget _buildFallbackBackground() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.2),
          radius: _flashOn ? 1.1 : 0.9,
          colors: _flashOn
              ? const [Color(0xFF5A5650), Color(0xFF282624), Color(0xFF121212)]
              : const [Color(0xFF34312E), Color(0xFF1C1B1A), Color(0xFF0E0E0E)],
        ),
      ),
    );
  }

  Widget _buildViewfinder(double boxSize) {
    return GestureDetector(
      onTap: () => showDemoAlert(context, 'QR scan'),
      child: SizedBox(
        width: boxSize + 18,
        height: boxSize + 18,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Inner translucent viewfinder frame over the live camera feed.
            Container(
              width: boxSize,
              height: boxSize,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: _flashOn ? 0.12 : 0.06),
                borderRadius: BorderRadius.circular(24),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _scanController,
                      builder: (context, child) {
                        final top =
                            22 + (_scanController.value * (boxSize - 46));
                        return Positioned(
                          left: 16,
                          right: 16,
                          top: top,
                          child: Container(
                            height: 2.5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color(0xFF4285F4),
                                  Color(0xFF34A853),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // 4-color rounded corner brackets matching the design.
            CustomPaint(
              size: Size.square(boxSize + 18),
              painter: const _FourColorBracketsPainter(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGalleryButton() {
    return Material(
      color: const Color(0xFFEAECEF),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: () => _showMessage('Upload QR image from gallery'),
        borderRadius: BorderRadius.circular(24),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.image_outlined, size: 19, color: Color(0xFF1F1F1F)),
              SizedBox(width: 8),
              Text(
                'Upload from gallery',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1F1F1F),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 3.5,
                decoration: BoxDecoration(
                  color: const Color(0xFF202124),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Scan any QR code to pay',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F1F1F),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pay • QR scanner • UPI',
                style: TextStyle(fontSize: 13.5, color: Color(0xFF444746)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FourColorBracketsPainter extends CustomPainter {
  const _FourColorBracketsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const stroke = 5.0;
    const len = 46.0;
    const radius = 26.0;

    Paint makePaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    // Top-left (soft red)
    final tl = Path()
      ..moveTo(stroke / 2, len)
      ..lineTo(stroke / 2, radius)
      ..quadraticBezierTo(stroke / 2, stroke / 2, radius, stroke / 2)
      ..lineTo(len, stroke / 2);
    canvas.drawPath(tl, makePaint(const Color(0xFFE57373)));

    // Top-right (amber/yellow)
    final tr = Path()
      ..moveTo(w - len, stroke / 2)
      ..lineTo(w - radius, stroke / 2)
      ..quadraticBezierTo(w - stroke / 2, stroke / 2, w - stroke / 2, radius)
      ..lineTo(w - stroke / 2, len);
    canvas.drawPath(tr, makePaint(const Color(0xFFF9AB00)));

    // Bottom-left (blue)
    final bl = Path()
      ..moveTo(stroke / 2, h - len)
      ..lineTo(stroke / 2, h - radius)
      ..quadraticBezierTo(stroke / 2, h - stroke / 2, radius, h - stroke / 2)
      ..lineTo(len, h - stroke / 2);
    canvas.drawPath(bl, makePaint(const Color(0xFF4285F4)));

    // Bottom-right (green)
    final br = Path()
      ..moveTo(w - len, h - stroke / 2)
      ..lineTo(w - radius, h - stroke / 2)
      ..quadraticBezierTo(
        w - stroke / 2,
        h - stroke / 2,
        w - stroke / 2,
        h - radius,
      )
      ..lineTo(w - stroke / 2, h - len);
    canvas.drawPath(br, makePaint(const Color(0xFF34A853)));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
