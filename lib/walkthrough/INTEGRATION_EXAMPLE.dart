/// ===================================================================
/// WALKTHROUGH INTEGRATION EXAMPLE
/// ===================================================================
/// 
/// This file shows how to integrate the walkthrough feature into any
/// existing screen WITHOUT modifying the existing code.
/// 
/// Just copy this pattern to wallet_screen.dart or home_screen.dart
/// ===================================================================

import 'package:centavizers/walkthrough/widgets/centavizer_walkthrough_popup.dart' show CentavizerWalkthroughPopup;
import 'package:centavizers/walkthrough/widgets/floating_walkthrough_button.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'constants/walkthrough_constants.dart';

/// Example: How to add walkthrough to Wallet Screen
/// This code can be added to any existing StatefulWidget
class WalkthroughIntegrationExample extends StatefulWidget {
  const WalkthroughIntegrationExample({Key? key}) : super(key: key);

  @override
  State<WalkthroughIntegrationExample> createState() => _WalkthroughIntegrationExampleState();
}

class _WalkthroughIntegrationExampleState extends State<WalkthroughIntegrationExample> {
  // ============ WALKTHROUGH STATE (Add these 2 lines) ============
  Timer? _walkthroughTimer;
  bool _showWalkthroughButton = false;
  // ================================================================

  @override
  void initState() {
    super.initState();
    
    // ============ WALKTHROUGH INITIALIZATION (Add this block) ============
    // Show floating button after 3 seconds
    _walkthroughTimer = Timer(WalkthroughConstants.floatingButtonDelay, () {
      if (mounted) {
        setState(() {
          _showWalkthroughButton = true;
        });
      }
    });
    // =====================================================================
  }

  @override
  void dispose() {
    // ============ WALKTHROUGH CLEANUP (Add this line) ============
    _walkthroughTimer?.cancel();
    // =============================================================
    super.dispose();
  }

  // ============ WALKTHROUGH HANDLER (Add this method) ============
  void _showWalkthroughPopup() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => CentavizerWalkthroughPopup(
        isDarkMode: Theme.of(context).brightness == Brightness.dark,
      ),
    );
  }
  // ================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Existing Screen'),
      ),
      body: Stack(
        children: [
          // ============ YOUR EXISTING CONTENT (Don't change anything) ============
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Your existing screen content'),
                const Text('Nothing is modified here'),
              ],
            ),
          ),
          // =======================================================================
          
          // ============ WALKTHROUGH BUTTON (Add this block at the end) ============
          if (_showWalkthroughButton)
            FloatingWalkthroughButton(
              onPressed: _showWalkthroughPopup,
              isDarkMode: Theme.of(context).brightness == Brightness.dark,
            ),
          // =========================================================================
        ],
      ),
    );
  }
}

/// ===================================================================
/// INTEGRATION CHECKLIST
/// ===================================================================
/// 
/// ✅ Step 1: Add 2 state variables (_walkthroughTimer, _showWalkthroughButton)
/// ✅ Step 2: Add timer initialization in initState()
/// ✅ Step 3: Add timer cleanup in dispose()
/// ✅ Step 4: Add _showWalkthroughPopup() method
/// ✅ Step 5: Wrap your body in Stack
/// ✅ Step 6: Add FloatingWalkthroughButton after your existing content
/// 
/// That's it! No existing code is modified.
/// ===================================================================

/// ===================================================================
/// COPY THIS TO wallet_screen.dart
/// ===================================================================
/// 
/// 1. Import at the top:
///    import '../../walkthrough/widgets/floating_walkthrough_button.dart';
///    import '../../walkthrough/widgets/centavizer_walkthrough_popup.dart';
///    import '../../walkthrough/constants/walkthrough_constants.dart';
///    import 'dart:async';
/// 
/// 2. Add the 2 state variables to _WalletScreenState
/// 3. Add the timer initialization to initState()
/// 4. Add the timer cleanup to dispose()
/// 5. Add the _showWalkthroughPopup() method
/// 6. Wrap your existing Scaffold body in a Stack
/// 7. Add the FloatingWalkthroughButton as the last child in Stack
/// 
/// Done! 🎉
/// ===================================================================

