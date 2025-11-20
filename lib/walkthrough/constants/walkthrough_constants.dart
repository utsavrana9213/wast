import 'package:flutter/material.dart';

/// App-wide constants for Centavizer Walkthrough
/// This is an isolated feature - does not affect existing app code
class WalkthroughConstants {
  // Branding Colors
  static const Color primaryPurple = Color(0xFF8B5CF6);
  static const Color secondaryIndigo = Color(0xFF6366F1);
  
  // Theme Colors - Light Mode
  static const Color lightBackground = Colors.white;
  static const Color lightCardBackground = Color(0xFFF8FAFC);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Colors.black;
  static const Color lightTextSecondary = Color(0xFF64748B);
  
  // Theme Colors - Dark Mode
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkCardBackground = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusRound = 999.0;
  
  // Animations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration pulseAnimation = Duration(milliseconds: 2000);
  static const Duration floatingButtonDelay = Duration(seconds: 3);
  
  // Touch Targets (iOS HIG minimum)
  static const double minTouchTarget = 44.0;
  
  // Walkthrough Configuration
  static const double walkthroughOverlayOpacity = 0.6;
  static const double walkthroughScreenCoverage = 0.88; // 88% of screen height
  
  // Asset Paths
  static const String walkthroughStep1 = 'assets/images/walkthrough/step1.png';
  static const String walkthroughStep2 = 'assets/images/walkthrough/step2.png';
  static const String walkthroughStep3 = 'assets/images/walkthrough/step3.png';
  static const String walkthroughStep4 = 'assets/images/walkthrough/step4.png';
}

/// Walkthrough step data model
class WalkthroughStepData {
  final String title;
  final String description;
  final String imagePath;
  final String emoji;
  
  const WalkthroughStepData({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.emoji,
  });
}

/// Predefined walkthrough steps for Centavizer
class CentavizerWalkthroughSteps {
  static const List<WalkthroughStepData> steps = [
    WalkthroughStepData(
      title: 'Track Your Daily Activities',
      description: 'Monitor your steps, workouts, sleep, and nutrition all in one place. Stay on top of your health goals.',
      imagePath: WalkthroughConstants.walkthroughStep1,
      emoji: '📊',
    ),
    WalkthroughStepData(
      title: 'Sync Your Health Data',
      description: 'Connect your health apps and sync your data securely. We support Apple Health and Google Fit.',
      imagePath: WalkthroughConstants.walkthroughStep2,
      emoji: '🔐',
    ),
    WalkthroughStepData(
      title: 'Explore Challenges',
      description: 'Discover exciting health challenges and activities. Complete them to earn bonus coins and unlock achievements!',
      imagePath: WalkthroughConstants.walkthroughStep3,
      emoji: '🎯',
    ),
    WalkthroughStepData(
      title: 'Earn Rewards',
      description: 'Get coins for staying active and healthy. Redeem them for gift cards, discounts, and exclusive rewards!',
      imagePath: WalkthroughConstants.walkthroughStep4,
      emoji: '🎁',
    ),
  ];
}

