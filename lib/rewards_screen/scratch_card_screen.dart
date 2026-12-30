import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'widgets/patterned_scratch_card.dart';

/// Interactive scratch-off card modal with finger-drag scratching, shimmer,
/// confetti burst, count-up reward reveal, and haptics.
class ScratchCardScreen extends StatefulWidget {
  const ScratchCardScreen({
    super.key,
    this.theme = ScratchCardTheme.blue,
    this.rewardAmount = '₹25',
    this.initiallyRevealed = false,
    this.onRevealed,
  });

  final ScratchCardTheme theme;
  final String rewardAmount;
  final bool initiallyRevealed;
  final VoidCallback? onRevealed;

  static Future<bool?> show(
    BuildContext context, {
    ScratchCardTheme theme = ScratchCardTheme.blue,
    String rewardAmount = '₹25',
    bool initiallyRevealed = false,
    VoidCallback? onRevealed,
  }) {
    return showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Scratch card',
      barrierColor: Colors.black.withValues(alpha: 0.72),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (context, animation, secondaryAnimation) =>
          ScratchCardScreen(
            theme: theme,
            rewardAmount: rewardAmount,
            initiallyRevealed: initiallyRevealed,
            onRevealed: onRevealed,
          ),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  State<ScratchCardScreen> createState() => _ScratchCardScreenState();
}

class _ScratchCardScreenState extends State<ScratchCardScreen>
    with TickerProviderStateMixin {
  static const double _cardSize = 268.0;
  static const double _brushRadius = 26.0;
  static const int _gridSize = 10;

  late final AnimationController _shimmerController;
  late final AnimationController _revealController;
  late final AnimationController _confettiController;
  late final List<_ConfettiParticle> _particles;

  final List<List<Offset>> _strokes = [];
  final Set<int> _scratchedCells = {};
  bool _revealed = false;
  late final int _targetNumericAmount;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    );

    if (widget.initiallyRevealed) {
      _revealed = true;
      _shimmerController.stop();
      _revealController.value = 1.0;
    }

    final digitsOnly = widget.rewardAmount.replaceAll(RegExp(r'[^0-9]'), '');
    _targetNumericAmount = int.tryParse(digitsOnly) ?? 0;

    final rng = math.Random(widget.rewardAmount.hashCode ^ 42);
    const palette = [
      Color(0xFF4285F4),
      Color(0xFFEA4335),
      Color(0xFFFBBC04),
      Color(0xFF34A853),
      Color(0xFFA855F7),
      Color(0xFFFF6D00),
    ];
    _particles = List.generate(42, (i) {
      final angle = (rng.nextDouble() * math.pi * 2);
      final speed = 110 + rng.nextDouble() * 190;
      return _ConfettiParticle(
        color: palette[i % palette.length],
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed - 90,
        size: 6 + rng.nextDouble() * 7,
        rotationSpeed: (rng.nextDouble() - 0.5) * 10,
        isCircle: i % 3 == 0,
      );
    });
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _revealController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _triggerReveal() {
    if (_revealed) return;
    HapticFeedback.mediumImpact();
    setState(() => _revealed = true);
    _shimmerController.stop();
    _revealController.forward(from: 0);
    _confettiController.forward(from: 0);
    widget.onRevealed?.call();
  }

  void _onPanStart(DragStartDetails details) {
    if (_revealed) return;
    final pos = details.localPosition;
    setState(() {
      _strokes.add([pos]);
      _markCellsAt(pos);
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_revealed) return;
    final pos = details.localPosition;
    if (_strokes.isEmpty) {
      _strokes.add([pos]);
    } else {
      _strokes.last.add(pos);
    }
    _markCellsAt(pos);
    setState(() {});
    // Auto-reveal with celebration once ~38% of the card is scratched.
    if (_scratchedCells.length >= (_gridSize * _gridSize * 0.38).round()) {
      _triggerReveal();
    }
  }

  void _markCellsAt(Offset pos) {
    final cellSize = _cardSize / _gridSize;
    final minX = ((pos.dx - _brushRadius) / cellSize).floor().clamp(
      0,
      _gridSize - 1,
    );
    final maxX = ((pos.dx + _brushRadius) / cellSize).floor().clamp(
      0,
      _gridSize - 1,
    );
    final minY = ((pos.dy - _brushRadius) / cellSize).floor().clamp(
      0,
      _gridSize - 1,
    );
    final maxY = ((pos.dy + _brushRadius) / cellSize).floor().clamp(
      0,
      _gridSize - 1,
    );
    for (var x = minX; x <= maxX; x++) {
      for (var y = minY; y <= maxY; y++) {
        _scratchedCells.add(y * _gridSize + x);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, top: 6),
                child: Material(
                  color: Colors.black.withValues(alpha: 0.42),
                  shape: const CircleBorder(),
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(_revealed),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
            const Spacer(),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Confetti burst layer behind & around the card.
                IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _confettiController,
                    builder: (context, _) {
                      if (!_revealed || _confettiController.value == 0) {
                        return const SizedBox.shrink();
                      }
                      return CustomPaint(
                        size: const Size(360, 360),
                        painter: _ConfettiPainter(
                          progress: _confettiController.value,
                          particles: _particles,
                        ),
                      );
                    },
                  ),
                ),
                // Main scratch card container.
                ScaleTransition(
                  scale: _revealed
                      ? TweenSequence<double>([
                          TweenSequenceItem(
                            tween: Tween(
                              begin: 1.0,
                              end: 1.07,
                            ).chain(CurveTween(curve: Curves.easeOut)),
                            weight: 40,
                          ),
                          TweenSequenceItem(
                            tween: Tween(
                              begin: 1.07,
                              end: 1.0,
                            ).chain(CurveTween(curve: Curves.elasticOut)),
                            weight: 60,
                          ),
                        ]).animate(_revealController)
                      : const AlwaysStoppedAnimation<double>(1.0),
                  child: GestureDetector(
                    onTap: _revealed ? null : _triggerReveal,
                    onPanStart: _onPanStart,
                    onPanUpdate: _onPanUpdate,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: SizedBox(
                        width: _cardSize,
                        height: _cardSize,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Underlying reward face.
                            _buildRewardFace(),
                            // Scratchable foil overlay fading out on reveal.
                            IgnorePointer(
                              ignoring: _revealed,
                              child: AnimatedOpacity(
                                opacity: _revealed ? 0.0 : 1.0,
                                duration: const Duration(milliseconds: 340),
                                curve: Curves.easeOut,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    PatternedScratchCard(
                                      theme: widget.theme,
                                      borderRadius: 24,
                                      child: Align(
                                        alignment: Alignment.bottomCenter,
                                        child: Container(
                                          margin: const EdgeInsets.only(
                                            bottom: 18,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withValues(
                                              alpha: 0.35,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: const Text(
                                            'Scratch or tap to reveal',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Subtle animated gleam across foil.
                                    AnimatedBuilder(
                                      animation: _shimmerController,
                                      builder: (context, _) {
                                        final slide =
                                            (_shimmerController.value * 2.4) -
                                            1.2;
                                        return IgnorePointer(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment(
                                                  slide - 0.35,
                                                  -0.9,
                                                ),
                                                end: Alignment(
                                                  slide + 0.35,
                                                  0.9,
                                                ),
                                                colors: [
                                                  Colors.white.withValues(
                                                    alpha: 0.0,
                                                  ),
                                                  Colors.white.withValues(
                                                    alpha: 0.24,
                                                  ),
                                                  Colors.white.withValues(
                                                    alpha: 0.0,
                                                  ),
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
                            // When dragging before auto-reveal, punch holes smoothly.
                            if (!_revealed && _strokes.isNotEmpty)
                              IgnorePointer(
                                child: CustomPaint(
                                  painter: _ClearedPreviewOverlayPainter(
                                    strokes: _strokes,
                                    brushRadius: _brushRadius,
                                    rewardAmount: widget.rewardAmount,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Container(
                          width: 38,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFDADCE0),
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        child: Text(
                          _revealed
                              ? 'You won ${widget.rewardAmount} ()'
                              : 'Earn up to ₹1,000 in cash',
                          key: ValueKey(_revealed),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1F1F1F),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Rewarded for using Pay',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF5F6368),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardFace() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _revealController,
            builder: (context, child) {
              final scale = _revealed
                  ? Tween<double>(begin: 0.6, end: 1.0)
                        .animate(
                          CurvedAnimation(
                            parent: _revealController,
                            curve: const Interval(
                              0.0,
                              0.6,
                              curve: Curves.easeOutBack,
                            ),
                          ),
                        )
                        .value
                  : 1.0;
              return Transform.scale(scale: scale, child: child);
            },
            child: Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF4CC),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.celebration_rounded,
                size: 38,
                color: Color(0xFFF59E0B),
              ),
            ),
          ),
          const SizedBox(height: 14),
          AnimatedBuilder(
            animation: _revealController,
            builder: (context, _) {
              final display = (_revealed && _targetNumericAmount > 0)
                  ? '₹${(_targetNumericAmount * Curves.easeOutCubic.transform(_revealController.value)).round()}'
                  : widget.rewardAmount;
              return Text(
                display,
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F1F1F),
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              ' Cashback Reward',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0B57D0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClearedPreviewOverlayPainter extends CustomPainter {
  const _ClearedPreviewOverlayPainter({
    required this.strokes,
    required this.brushRadius,
    required this.rewardAmount,
  });

  final List<List<Offset>> strokes;
  final double brushRadius;
  final String rewardAmount;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      if (stroke.length == 1) {
        path.addOval(
          Rect.fromCircle(center: stroke.first, radius: brushRadius),
        );
        continue;
      }
      final sub = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (var i = 1; i < stroke.length; i++) {
        sub.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.save();
      // Reveal crisp white scratch trail with glowing soft edge
      canvas.drawPath(
        sub,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.92)
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = brushRadius * 1.9,
      );
      canvas.restore();
    }
    if (path.computeMetrics().isNotEmpty) {
      canvas.drawPath(
        path,
        Paint()..color = Colors.white.withValues(alpha: 0.92),
      );
    }

    // Clip reward peek hint through the scratched region.
    canvas.save();
    for (final stroke in strokes) {
      for (final point in stroke) {
        path.addOval(Rect.fromCircle(center: point, radius: brushRadius * 0.9));
      }
    }
    canvas.clipPath(path);
    final tp = TextPainter(
      text: TextSpan(
        text: rewardAmount,
        style: const TextStyle(
          fontSize: 44,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1F1F1F),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset((size.width - tp.width) / 2, (size.height - tp.height) / 2 + 8),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ClearedPreviewOverlayPainter oldDelegate) =>
      true;
}

class _ConfettiParticle {
  const _ConfettiParticle({
    required this.color,
    required this.vx,
    required this.vy,
    required this.size,
    required this.rotationSpeed,
    required this.isCircle,
  });

  final Color color;
  final double vx;
  final double vy;
  final double size;
  final double rotationSpeed;
  final bool isCircle;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({required this.progress, required this.particles});

  final double progress;
  final List<_ConfettiParticle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final t = progress * 1.45;
    final opacity = (1.0 - Curves.easeIn.transform(progress)).clamp(0.0, 1.0);
    const gravity = 320.0;

    for (final p in particles) {
      final dx = p.vx * t * (1.0 - progress * 0.25);
      final dy = p.vy * t + 0.5 * gravity * t * t;
      final paint = Paint()..color = p.color.withValues(alpha: opacity);
      canvas.save();
      canvas.translate(center.dx + dx, center.dy + dy);
      canvas.rotate(p.rotationSpeed * t);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size * 0.45, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size,
              height: p.size * 0.55,
            ),
            const Radius.circular(2),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
