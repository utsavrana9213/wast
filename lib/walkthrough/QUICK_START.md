# 🚀 Walkthrough Feature - Quick Start

## ⚡ 5-Minute Integration

### 1️⃣ Add Imports (Top of File)

```dart
import 'dart:async';
import '../../walkthrough/widgets/floating_walkthrough_button.dart';
import '../../walkthrough/widgets/centavizer_walkthrough_popup.dart';
import '../../walkthrough/constants/walkthrough_constants.dart';
```

### 2️⃣ Add State Variables

```dart
Timer? _walkthroughTimer;
bool _showWalkthroughButton = false;
```

### 3️⃣ Initialize Timer (in initState)

```dart
_walkthroughTimer = Timer(WalkthroughConstants.floatingButtonDelay, () {
  if (mounted) {
    setState(() {
      _showWalkthroughButton = true;
    });
  }
});
```

### 4️⃣ Cleanup Timer (in dispose)

```dart
_walkthroughTimer?.cancel();
```

### 5️⃣ Add UI (Wrap body in Stack)

```dart
body: Stack(
  children: [
    // ✅ Your existing content (unchanged)
    YourExistingWidget(),
    
    // ✅ Add this
    if (_showWalkthroughButton)
      FloatingWalkthroughButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => CentavizerWalkthroughPopup(
              isDarkMode: Theme.of(context).brightness == Brightness.dark,
            ),
          );
        },
      ),
  ],
)
```

---

## ✅ Done!

Run:
```bash
flutter run --flavor prod
```

Wait 3 seconds → FAB appears → Tap → See walkthrough! 🎉

---

## 📚 Full Docs

- Complete guide: `lib/walkthrough/README.md`
- Full example: `lib/walkthrough/INTEGRATION_EXAMPLE.dart`
- Summary: `WALKTHROUGH_FEATURE_COMPLETE.md`

