import 'package:flutter/material.dart';

/// Responsive helper optimized for iPhone screen sizes
/// This is isolated - doesn't interfere with existing ResponsiveHelper if any
/// 
/// iPhone 16: 393 × 852 logical pixels (6.1" display)
/// iPhone 16 Pro: 402 × 874 logical pixels (6.3" display)
/// iPhone 16 Pro Max: 440 × 956 logical pixels (6.9" display)
class WalkthroughResponsiveHelper {
  final BuildContext context;
  
  WalkthroughResponsiveHelper(this.context);
  
  double get screenWidth => MediaQuery.of(context).size.width;
  double get screenHeight => MediaQuery.of(context).size.height;
  
  // Screen type detection
  bool get isIPhone16 => screenWidth >= 390 && screenWidth <= 395;
  bool get isIPhone16Pro => screenWidth >= 400 && screenWidth <= 405;
  bool get isIPhone16ProMax => screenWidth >= 435 && screenWidth <= 445;
  
  // Safe area insets
  EdgeInsets get safeAreaPadding => MediaQuery.of(context).padding;
  double get topSafeArea => MediaQuery.of(context).padding.top;
  double get bottomSafeArea => MediaQuery.of(context).padding.bottom;
  
  // Responsive spacing
  double get horizontalPadding {
    if (screenWidth <= 395) return 16.0; // iPhone 16
    if (screenWidth <= 405) return 20.0; // iPhone 16 Pro
    return 24.0; // iPhone 16 Pro Max
  }
  
  double get verticalSpacing {
    if (screenWidth <= 395) return 20.0; // iPhone 16
    if (screenWidth <= 405) return 24.0; // iPhone 16 Pro
    return 28.0; // iPhone 16 Pro Max
  }
  
  // Responsive font sizes
  double get heroTitleSize {
    if (screenWidth <= 395) return 26.0; // iPhone 16
    if (screenWidth <= 405) return 28.0; // iPhone 16 Pro
    return 32.0; // iPhone 16 Pro Max
  }
  
  double get heroSubtitleSize {
    if (screenWidth <= 395) return 15.0; // iPhone 16
    if (screenWidth <= 405) return 16.0; // iPhone 16 Pro
    return 17.0; // iPhone 16 Pro Max
  }
  
  double get sectionTitleSize {
    if (screenWidth <= 395) return 18.0; // iPhone 16
    if (screenWidth <= 405) return 20.0; // iPhone 16 Pro
    return 22.0; // iPhone 16 Pro Max
  }
  
  // Modal/Dialog sizing for walkthrough
  double get modalMaxWidth {
    if (screenWidth <= 395) return screenWidth - 32; // iPhone 16
    if (screenWidth <= 405) return screenWidth - 40; // iPhone 16 Pro
    return screenWidth - 48; // iPhone 16 Pro Max
  }
  
  double get modalMaxHeight {
    if (screenHeight <= 860) return screenHeight * 0.85; // iPhone 16
    if (screenHeight <= 880) return screenHeight * 0.87; // iPhone 16 Pro
    return screenHeight * 0.88; // iPhone 16 Pro Max
  }
  
  // Mockup image height in walkthrough
  double get walkthroughImageHeight {
    if (screenHeight <= 860) return 280.0; // iPhone 16
    if (screenHeight <= 880) return 300.0; // iPhone 16 Pro
    return 320.0; // iPhone 16 Pro Max
  }
  
  // Bottom floating button position
  double get floatingButtonBottom {
    return bottomSafeArea > 0 ? bottomSafeArea + 16 : 20.0;
  }
  
  double get floatingButtonRight {
    return horizontalPadding;
  }
}

