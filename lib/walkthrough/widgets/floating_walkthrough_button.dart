import 'package:flutter/material.dart';
import '../constants/walkthrough_constants.dart';
import '../utils/walkthrough_responsive.dart';

/// Floating action button for triggering walkthrough
/// This is a standalone widget that can be added to any screen
/// without modifying existing code
class FloatingWalkthroughButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isDarkMode;

  const FloatingWalkthroughButton({
    Key? key,
    required this.onPressed,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  State<FloatingWalkthroughButton> createState() => _FloatingWalkthroughButtonState();
}

class _FloatingWalkthroughButtonState extends State<FloatingWalkthroughButton>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _scaleController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    
    // Pulse animation (continuous)
    _pulseController = AnimationController(
      duration: WalkthroughConstants.pulseAnimation,
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
    
    // Glow animation
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
    
    // Scale animation (on press)
    _scaleController = AnimationController(
      duration: WalkthroughConstants.animationFast,
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _scaleController.dispose();
    super.dispose();
  }
  
  void _handleTapDown(TapDownDetails details) {
    _scaleController.forward();
  }
  
  void _handleTapUp(TapUpDetails details) {
    _scaleController.reverse();
    widget.onPressed();
  }
  
  void _handleTapCancel() {
    _scaleController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = WalkthroughResponsiveHelper(context);
    
    return Positioned(
      bottom: responsive.floatingButtonBottom,
      right: responsive.floatingButtonRight,
      child: Semantics(
        button: true,
        label: 'See how Centavizer works',
        child: GestureDetector(
          onTapDown: _handleTapDown,
          onTapUp: _handleTapUp,
          onTapCancel: _handleTapCancel,
          child: AnimatedBuilder(
            animation: Listenable.merge([_pulseAnimation, _scaleAnimation, _glowAnimation]),
            builder: (context, child) {
              return Transform.scale(
                scale: _pulseAnimation.value * (1.0 - (1.0 - _scaleAnimation.value)),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: WalkthroughConstants.minTouchTarget,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: responsive.screenWidth <= 395 ? 18 : 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        WalkthroughConstants.primaryPurple,
                        WalkthroughConstants.secondaryIndigo,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(WalkthroughConstants.radiusRound),
                    boxShadow: [
                      BoxShadow(
                        color: WalkthroughConstants.primaryPurple.withOpacity(_glowAnimation.value),
                        blurRadius: 24,
                        spreadRadius: 2,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        '👋',
                        style: TextStyle(fontSize: 20),
                      ),
                      SizedBox(width: WalkthroughConstants.spacingS),
                      Text(
                        'How It Works',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: responsive.screenWidth <= 395 ? 13 : 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

