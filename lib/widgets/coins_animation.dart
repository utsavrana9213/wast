import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class CoinsAnimation extends StatefulWidget {
  final int coinCount; // default 12
  final Duration duration; // default 2s
  final VoidCallback? onAnimationComplete;
  final int? addedAmount; // for banner "+{amount} coins"
  final bool showBanner;
  final String? bannerTitle; // override title
  final List<String>? messages; // override messages with [amount] placeholder
  // Backward-compat: accept but unused in new painter
  final Color? coinColor;
  final double? coinSize;

  const CoinsAnimation({
    Key? key,
    this.coinCount = 12,
    this.duration = const Duration(milliseconds: 2000),
    this.onAnimationComplete,
    this.addedAmount,
    this.showBanner = true,
    this.bannerTitle,
    this.messages,
    this.coinColor,
    this.coinSize,
  }) : super(key: key);

  @override
  State<CoinsAnimation> createState() => _CoinsAnimationState();
}

class _CoinsAnimationState extends State<CoinsAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller; // coins timeline
  final AudioPlayer _audioPlayer = AudioPlayer();
  final Random _random = Random();

  // Banner
  late AnimationController _bannerInController; // 300ms
  late AnimationController _bannerOutController; // 500ms
  bool _showBanner = false;
  late Future<void> _bannerSequence; // completes when banner fully finishes

  // Precomputed per-coin specs
  late List<_CoinSpec> _coins;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener((status) async {
        if (status == AnimationStatus.completed) {
          // Ensure the banner sequence (if any) completes before signaling
          if (widget.showBanner) {
            await _bannerSequence;
          }
          widget.onAnimationComplete?.call();
        }
      })
      ..forward();

    _computeCoins();

    // Sound after 200ms
    _preloadAndPlaySound();

    // Banner sequence: Premium animation with slide + fade + scale
    _bannerInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300), // Appear: 300ms
    );
    _bannerOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250), // Disappear: 250ms
    );
    _bannerSequence = widget.showBanner ? _playBannerSequence() : Future.value();
  }

  Future<void> _playBannerSequence() async {
    await Future.delayed(const Duration(milliseconds: 400)); // small entrance delay
    if (!mounted) return;
    setState(() { _showBanner = true; });
    await _bannerInController.forward(); // 300ms in
    await Future.delayed(const Duration(milliseconds: 6000)); // visible window
    if (!mounted) return;
    await _bannerOutController.forward(); // 250ms out
    if (!mounted) return;
    setState(() { _showBanner = false; });
  }

  Future<void> _preloadAndPlaySound() async {
    try {
      await _audioPlayer.setSourceAsset('sounds/coin-spill-105867.mp3');
      await _audioPlayer.setVolume(0.6);
      await Future.delayed(const Duration(milliseconds: 200));
      await _audioPlayer.resume();
    } catch (_) {
      // Silent fallback
    }
  }

  void _computeCoins() {
    final totalMs = widget.duration.inMilliseconds;
    _coins = List.generate(widget.coinCount, (i) {
      final delayMs = i * 100; // 100ms stagger
      final effMs = (totalMs - delayMs).clamp(200, totalMs); // ensure >0
      final isEven = i % 2 == 0;
      final baseX = isEven ? 30.0 : -30.0; // bias right/left
      final randX = (_random.nextDouble() * 200) - 100; // ±100
      final endX = baseX + randX;
      final endY = (_random.nextDouble() * 40) - 10; // -10..+30
      return _CoinSpec(
        delay: Duration(milliseconds: delayMs),
        effective: Duration(milliseconds: effMs),
        endOffset: Offset(endX, endY),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _bannerInController.dispose();
    _bannerOutController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final center = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
          return Stack(
            children: [
              // Semi-transparent backdrop
              Container(
                color: Colors.black.withOpacity(0.3),
              ),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return CustomPaint(
                    size: Size(constraints.maxWidth, constraints.maxHeight),
                    painter: _CoinsPainter(
                      progress: _controller.value,
                      coins: _coins,
                      center: center,
                      durationMs: widget.duration.inMilliseconds,
                    ),
                  );
                },
              ),
              if (_showBanner && (widget.addedAmount ?? 0) > 0)
                Positioned(
                  top: 80,
                  left: 0,
                  right: 0,
                  child: AnimatedBuilder(
                    animation: Listenable.merge([
                      _bannerInController,
                      _bannerOutController,
                    ]),
                    builder: (context, child) {
                      final inV = _bannerInController.value;
                      final outV = _bannerOutController.value;
                      // Premium animation: slide up + fade + scale
                      final opacity = (inV.clamp(0.0, 1.0) * (1.0 - outV)).clamp(0.0, 1.0);
                      final scale = (0.85 + 0.15 * inV) * (1.0 - 0.15 * outV); // Scale 0.85 -> 1.0
                      final translateY = (24 * (1 - inV)) - (24 * outV); // Slide up 24px on enter/exit
              return Opacity(
                        opacity: opacity,
                        child: Transform.translate(
                          offset: Offset(0, translateY),
                          child: Transform.scale(
                            scale: scale,
                    child: _SuccessBanner(
                      amount: widget.addedAmount!,
                      bannerTitle: widget.bannerTitle,
                      messages: widget.messages,
                    ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _CoinSpec {
  final Duration delay;
  final Duration effective;
  final Offset endOffset; // relative from center

  const _CoinSpec({required this.delay, required this.effective, required this.endOffset});
}

class _CoinsPainter extends CustomPainter {
  final double progress; // 0..1 of master timeline
  final List<_CoinSpec> coins;
  final Offset center;
  final int durationMs;

  _CoinsPainter({required this.progress, required this.coins, required this.center, required this.durationMs});

  // Tailwind-like palette
  static const Color y100 = Color(0xFFFEF9C3);
  static const Color y200 = Color(0xFFFEF08A);
  static const Color y300 = Color(0xFFFDE047);
  static const Color y400 = Color(0xFFFACC15);
  static const Color y600 = Color(0xFFCA8A04);

  @override
  void paint(Canvas canvas, Size size) {
    final coinOuter = 32.0;
    final coinInner = 16.0;

    for (int i = 0; i < coins.length; i++) {
      final spec = coins[i];
      // Absolute time along the master timeline (in ms)
      final tAbs = (progress * durationMs).clamp(0.0, durationMs.toDouble());
      // Map to this coin's local 0..1 timeline considering its delay and effective span
      final tLocal = ((tAbs - spec.delay.inMilliseconds) / spec.effective.inMilliseconds).clamp(0.0, 1.0);

      if (tLocal <= 0) {
        continue; // not started yet
      }

      // Easing: ease-out (cubic)
      final eased = _easeOutCubic(tLocal);

      // Position
      final dx = spec.endOffset.dx * eased;
      final dy = spec.endOffset.dy * eased;
      final pos = Offset(center.dx + dx, center.dy + dy);

      // Scale 0.8 -> 1.0
      final scale = 0.8 + 0.2 * eased;

      // Opacity: fade out during last 500ms of this coin's effective span
      final fadeStartFrac = (spec.effective.inMilliseconds - 500) / spec.effective.inMilliseconds;
      double opacity;
      if (tLocal <= fadeStartFrac) {
        opacity = 1.0;
      } else {
        final fadeProgress = ((tLocal - fadeStartFrac) / (1 - fadeStartFrac)).clamp(0.0, 1.0);
        opacity = (1.0 - fadeProgress);
      }
      if (opacity <= 0) continue;

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.scale(scale);

      // Shadow
      final shadowPaint = Paint()
        ..color = Colors.black.withOpacity(0.25 * opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
      canvas.drawCircle(const Offset(2, 4), coinOuter / 2, shadowPaint);

      // Outer circle with radial gradient
      final outerShader = RadialGradient(
        colors: const [y300, y400, y600],
        stops: const [0.2, 0.6, 1.0],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: coinOuter / 2));
      final outerPaint = Paint()
        ..shader = outerShader
        ..style = PaintingStyle.fill
        ..color = Colors.white.withOpacity(opacity);
      canvas.drawCircle(Offset.zero, coinOuter / 2, outerPaint);

      // Border 2px y200
      final borderPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = y200.withOpacity(opacity * 0.8);
      canvas.drawCircle(Offset.zero, coinOuter / 2, borderPaint);

      // Inner circle with gradient
      final innerShader = RadialGradient(
        colors: const [y100, y300],
        stops: const [0.2, 1.0],
      ).createShader(Rect.fromCircle(center: const Offset(0, -2), radius: coinInner / 2));
      final innerPaint = Paint()
        ..shader = innerShader
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset.zero, coinInner / 2, innerPaint);

      canvas.restore();
    }
  }

  double _easeOutCubic(double t) {
    final p = t - 1;
    return p * p * p + 1;
  }

  @override
  bool shouldRepaint(covariant _CoinsPainter oldDelegate) {
    return progress != oldDelegate.progress || coins != oldDelegate.coins || center != oldDelegate.center;
  }
}

class _SuccessBanner extends StatelessWidget {
  final int amount;
  final String? bannerTitle;
  final List<String>? messages;
  const _SuccessBanner({required this.amount, this.bannerTitle, this.messages});

  String _formatAmount(int v) {
    final str = v.toString();
    final buf = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      buf.write(str[i]);
      count++;
      if (count % 3 == 0 && i != 0) buf.write(',');
    }
    return buf.toString().split('').reversed.join();
  }

  String _getRandomMessage() {
    final base = messages ?? [
      "Nice! +[amount] coins for checking in today.",
      "You're on a roll! +[amount] coins earned today.",
      "Welcome back! +[amount] coins added to your wallet.",
      "Thanks for showing up! +[amount] coins rewarded.",
      "Daily streak continues! +[amount] coins collected.",
      "Great to see you! +[amount] coins earned today.",
      "Your consistency pays off! +[amount] coins added.",
      "Keep it up! +[amount] coins for today's check-in.",
      "Boom! +[amount] coins dropped into your wallet.",
      "Way to go! +[amount] coins for your daily login."
    ];
    final random = Random();
    final selectedMessage = base[random.nextInt(base.length)];
    return selectedMessage.replaceAll('[amount]', _formatAmount(amount));
  }

  @override
  Widget build(BuildContext context) {
    final message = _getRandomMessage();
    final formattedAmount = "+${_formatAmount(amount)}";
    
    // Split message to highlight the amount
    final parts = message.split(formattedAmount);
    
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xE63F2705), // hsl(45, 80%, 25%, 0.9)
              Color(0xE64D3207), // hsl(48, 85%, 30%, 0.9)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: const Color(0x80FDE68A), width: 2), // hsl(48, 96%, 62%, 0.5)
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x66FFC700), // hsl(45, 100%, 50%, 0.4) - Golden glow
              blurRadius: 40,
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Color(0x4D000000), // hsl(0, 0%, 0%, 0.3) - Depth shadow
              blurRadius: 30,
              spreadRadius: 0,
              offset: Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              bannerTitle ?? 'Daily Rewards Credited',
              style: TextStyle(
                color: Color(0xFFFDE68A), // hsl(48, 96%, 62%) - Bright gold
                fontWeight: FontWeight.w700,
                fontSize: 18,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            // Subtitle with highlighted amount
            RichText(
              text: TextSpan(
                children: [
                  if (parts.isNotEmpty)
                    TextSpan(
                      text: parts[0],
                      style: const TextStyle(
                        color: Color(0xFFFEF3C7), // hsl(48, 96%, 89%) - Golden cream
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  TextSpan(
                    text: formattedAmount,
                    style: const TextStyle(
                      color: Color(0xFFFDE68A), // hsl(48, 96%, 62%) - Bold bright gold
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  if (parts.length > 1)
                    TextSpan(
                      text: parts[1],
                      style: const TextStyle(
                        color: Color(0xFFFEF3C7), // hsl(48, 96%, 89%) - Golden cream
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                ],
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
