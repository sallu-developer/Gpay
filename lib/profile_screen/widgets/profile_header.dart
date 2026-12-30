import 'package:flutter/material.dart';

import '../profile_colors.dart';

/// Scenic top profile header with name, UPI ID, UPI number badge, and QR avatar.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.upiId,
    required this.phoneNumber,
    required this.onMenuSelected,
    required this.onCopyUpi,
    required this.onQrAvatarTap,
    this.imageAsset,
  });

  final String name;
  final String upiId;
  final String phoneNumber;
  final ValueChanged<String> onMenuSelected;
  final VoidCallback onCopyUpi;
  final VoidCallback onQrAvatarTap;

  /// Optional asset path to show a real profile photo later.
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ProfileColors.headerCream,
            Color(0xFFF6F9EE),
            Colors.white,
          ],
          stops: [0.0, 0.72, 1.0],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: _ProfileBackdropPainter()),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, topPadding + 6, 8, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: PopupMenuButton<String>(
                    icon: const Icon(
                      Icons.more_vert_rounded,
                      color: Color(0xFF9AA0A6),
                      size: 24,
                    ),
                    onSelected: onMenuSelected,
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'Share profile',
                        child: Text('Share profile'),
                      ),
                      PopupMenuItem(
                        value: 'Settings',
                        child: Text('Settings'),
                      ),
                      PopupMenuItem(
                        value: 'Get help',
                        child: Text('Get help'),
                      ),
                    ],
                  ),
                ),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w500,
                    color: ProfileColors.textPrimary,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'UPI ID:',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: ProfileColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          InkWell(
                            onTap: onCopyUpi,
                            borderRadius: BorderRadius.circular(6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                upiId,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w400,
                                  color: ProfileColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 10,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                phoneNumber,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: ProfileColors.textPrimary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.fromLTRB(6, 4, 10, 4),
                                decoration: BoxDecoration(
                                  color: ProfileColors.softBluePill,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.check_circle_rounded,
                                      size: 16,
                                      color: ProfileColors.primaryBlue,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'UPI number',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF0A4AB2),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    _QrAvatar(
                      imageAsset: imageAsset,
                      onTap: onQrAvatarTap,
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QrAvatar extends StatelessWidget {
  const _QrAvatar({
    required this.onTap,
    this.imageAsset,
  });

  final VoidCallback onTap;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 82,
        height: 82,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFD7CCC8),
                border: Border.all(color: Colors.white, width: 2.5),
                image: imageAsset != null
                    ? DecorationImage(
                        image: AssetImage(imageAsset!),
                        fit: BoxFit.cover,
                      )
                    : null,
                gradient: imageAsset == null
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF7D5A50), Color(0xFF2B1B17)],
                      )
                    : null,
              ),
              child: imageAsset == null
                  ? const Icon(
                      Icons.person,
                      size: 46,
                      color: Color(0xFFF3D7C8),
                    )
                  : null,
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.qr_code_2_rounded,
                  size: 19,
                  color: ProfileColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Subtle pastel sun, rolling hills, tree, and leaf shapes matching the header art.
class _ProfileBackdropPainter extends CustomPainter {
  const _ProfileBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft pastel yellow sun/arc shapes
    canvas.drawCircle(
      Offset(w * 0.72, h * 0.48),
      46,
      Paint()..color = const Color(0xFFFDF0BE).withValues(alpha: 0.75),
    );
    canvas.drawCircle(
      Offset(w * 0.20, h * 0.42),
      68,
      Paint()..color = const Color(0xFFF8F1D8).withValues(alpha: 0.65),
    );

    // Back mint hill
    final hillBack = Path()
      ..moveTo(0, h * 0.60)
      ..quadraticBezierTo(w * 0.28, h * 0.46, w * 0.56, h * 0.58)
      ..quadraticBezierTo(w * 0.80, h * 0.44, w, h * 0.52)
      ..lineTo(w, h * 0.72)
      ..lineTo(0, h * 0.72)
      ..close();
    canvas.drawPath(
      hillBack,
      Paint()..color = const Color(0xFFE3F2DC).withValues(alpha: 0.8),
    );

    // Gentle sage wave on bottom-right
    final hillWave = Path()
      ..moveTo(w * 0.35, h * 0.88)
      ..quadraticBezierTo(w * 0.68, h * 0.74, w, h * 0.82)
      ..lineTo(w, h * 0.96)
      ..lineTo(w * 0.35, h * 0.96)
      ..close();
    canvas.drawPath(
      hillWave,
      Paint()..color = const Color(0xFFEAF5E9).withValues(alpha: 0.9),
    );

    // Small tree on right
    canvas.drawLine(
      Offset(w * 0.94, h * 0.45),
      Offset(w * 0.94, h * 0.56),
      Paint()
        ..color = const Color(0xFFA1887F)
        ..strokeWidth = 2.4,
    );
    canvas.drawCircle(
      Offset(w * 0.94, h * 0.43),
      10,
      Paint()..color = const Color(0xFFB5DCAA),
    );

    // Small leaves on bottom-left corner
    final leafPaint = Paint()..color = const Color(0xFFE4F2E0);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.04, h * 0.90), width: 14, height: 28),
      leafPaint,
    );
    canvas.save();
    canvas.translate(w * 0.07, h * 0.92);
    canvas.rotate(0.55);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 12, height: 26),
      leafPaint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
