# 📱 Debug Flutter App on Real iOS Device - Complete Guide

## 🎯 **Overview**

This guide will help you run and debug the Centavizer app on your real iPhone/iPad with full console logs and debugging capabilities.

---

## ✅ **Prerequisites**

Before you start, ensure:

1. ✅ **Xcode is installed** (you already have it)
2. ✅ **Apple Developer Account** (free or paid)
3. ✅ **USB Cable** to connect iPhone to Mac
4. ✅ **iPhone unlocked** and **"Trust This Computer"** accepted
5. ✅ **iPhone has iOS 12.0 or later**

---

## 🔌 **Method 1: Debug via USB Cable** (Most Reliable)

### **Step 1: Connect Your iPhone**

1. Connect your iPhone to Mac using USB cable
2. Unlock your iPhone
3. When prompted "Trust This Computer?", tap **Trust**
4. Enter your iPhone passcode

### **Step 2: Check if Device is Detected**

Open Terminal and run:

```bash
flutter devices
```

**Expected Output:**
```
Found 3 connected devices:
  iPhone 13 Pro (mobile) • 00008101-000123456789ABCD • ios • iOS 17.0
  iPhone 16 Pro (mobile) • C39BF893-3370-4CA2-8017 • ios • iOS 18.6 (simulator)
  macOS (desktop)        • macos                    • darwin-arm64
```

If your iPhone shows up, you're ready to go! ✅

---

### **Step 3: Run App on Real Device**

```bash
cd "/Users/chirag/Downloads/FlutterApp-Centa--master 2"

# Run on the connected iPhone
flutter run --flavor prod --debug
```

**Or specify device explicitly:**

```bash
# List devices and get device ID
flutter devices

# Run on specific device by ID
flutter run --flavor prod --debug -d 00008101-000123456789ABCD
```

**Or by device name:**

```bash
flutter run --flavor prod --debug -d "iPhone"
```

---

### **Step 4: View Console Logs**

Once the app is running, you'll see all logs in your Terminal:

```
flutter: 🌍 Fetching nearby rewards:
flutter:   URL: https://api.centavizer.com/api/nearbyRewards?long=77.1025&lat=28.7041&distance=20000
flutter:   Latitude: 28.7041
flutter:   Longitude: 77.1025

flutter: 📍 NearByReward API Response:
flutter:   Success: true
flutter:   Status: 200
flutter:   Message: Nearby Rewards fetched successfully
flutter:   Data count: 81
```

---

## 🔄 **Method 2: Wireless Debugging** (iOS 13+)

If you want to debug without USB cable (after initial setup):

### **Step 1: Enable Wireless Debugging in Xcode**

1. Connect iPhone via USB first
2. Open Xcode → Window → Devices and Simulators
3. Select your iPhone
4. Check **"Connect via network"**
5. Wait for network icon to appear next to device
6. Disconnect USB cable

### **Step 2: Verify Wireless Connection**

```bash
flutter devices
```

You should see your iPhone with a network icon or labeled as "wirelessly connected"

### **Step 3: Run App Wirelessly**

```bash
flutter run --flavor prod --debug
```

---

## 🐛 **Common Issues & Solutions**

### **Issue 1: Device Not Detected**

**Symptoms:**
```bash
$ flutter devices
No devices detected.
```

**Solutions:**

1. **Check USB Cable:**
   - Try a different cable
   - Ensure it's a data cable, not just charging cable

2. **Trust Computer:**
   - Unlock iPhone → Settings → General → Device Management
   - Trust the developer certificate

3. **Restart Services:**
   ```bash
   # Kill and restart iOS debug service
   killall -9 com.apple.CoreSimulator.CoreSimulatorService
   killall -9 ios-deploy
   
   # Check again
   flutter devices
   ```

4. **Check iOS Support:**
   ```bash
   # Ensure iOS support is installed
   flutter doctor
   
   # If iOS support missing, reinstall Xcode command line tools
   xcode-select --install
   ```

---

### **Issue 2: "Code Signing Required"**

**Error:**
```
Code signing is required for product type 'Application' in SDK 'iOS 17.0'
```

**Solution:**

1. Open Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. In Xcode:
   - Click **Runner** in left sidebar
   - Select **Runner** under TARGETS
   - Go to **Signing & Capabilities** tab
   - Check **"Automatically manage signing"**
   - Select your **Team** (Apple ID)
   - Change **Bundle Identifier** if needed (e.g., `com.yourname.centavizers`)

3. Build again:
   ```bash
   flutter run --flavor prod --debug
   ```

---

### **Issue 3: "Provisioning Profile Not Found"**

**Solution:**

1. In Xcode → Preferences → Accounts
2. Add your Apple ID if not already added
3. Click **Download Manual Profiles**
4. Try building again

---

### **Issue 4: "Failed to Verify Code Signature"**

**Error on iPhone:**
```
Untrusted Developer: Your device management settings do not allow apps from this developer to be run on this iPhone.
```

**Solution:**

1. On iPhone: Settings → General → Device Management / VPN & Device Management
2. Find your Apple ID / Developer profile
3. Tap **Trust**
4. Confirm **Trust**

---

## 📊 **Advanced Debugging**

### **View Detailed Logs**

```bash
# Run with verbose logging
flutter run --flavor prod --debug --verbose

# View system logs
flutter logs

# View Xcode console
open ios/Runner.xcworkspace
# Then: View → Debug Area → Show Debug Area (⌘ + Shift + Y)
```

### **Hot Reload & Hot Restart**

While app is running:

- Press `r` for **hot reload** (update UI instantly)
- Press `R` for **hot restart** (restart app)
- Press `q` to **quit**

### **Flutter DevTools**

Open DevTools for advanced debugging:

```bash
# While app is running, get DevTools URL from terminal
# Example: http://127.0.0.1:9100?uri=http://127.0.0.1:52203/...

# Or run:
flutter pub global activate devtools
flutter pub global run devtools
```

Then open the URL in your browser.

---

## 🗺️ **Debugging Rewards Map Issue**

### **Step 1: Run on Real Device**

```bash
cd "/Users/chirag/Downloads/FlutterApp-Centa--master 2"
flutter run --flavor prod --debug
```

### **Step 2: Navigate to Rewards Map**

In the app:
1. Go to Home screen
2. Tap on "Rewards Map" or "Nearby Rewards"

### **Step 3: Check Console Logs**

Look for these specific logs:

**Location Data:**
```
flutter: 🌍 Fetching nearby rewards:
flutter:   URL: https://api.centavizer.com/api/nearbyRewards?long=X.XXXX&lat=Y.YYYY&distance=20000
flutter:   Latitude: Y.YYYY
flutter:   Longitude: X.XXXX
```

**API Response:**
```
flutter: 📍 NearByReward API Response:
flutter:   Success: true/false
flutter:   Status: 200
flutter:   Message: ...
flutter:   Data count: XX
```

**Errors (if any):**
```
flutter: ❌ NearByReward API Exception: <error details>
```

### **Step 4: Analyze Results**

| Log | Meaning | Action |
|-----|---------|--------|
| `Latitude: 0.0` | Location not available | Check location permissions |
| `Data count: 0` | No rewards nearby | Backend has no rewards in your area |
| `Success: false` | API error | Check backend logs |
| `Exception: ...` | Network/auth error | Check internet & re-login |

---

## 📱 **Location Permissions on Real Device**

The Rewards Map needs location permissions. Ensure:

1. **In App:** When prompted, allow location access
2. **In Settings:**
   - Settings → Privacy & Security → Location Services → **ON**
   - Scroll to **Centavizer** → Select **"While Using the App"**

---

## 🎯 **Quick Debugging Checklist**

Before reporting issues, check:

- [ ] iPhone is detected by `flutter devices`
- [ ] App builds and launches successfully
- [ ] Location permissions granted in iOS Settings
- [ ] Internet connection is active
- [ ] You're logged in with valid account
- [ ] Console shows 🌍 and 📍 logs when navigating to Rewards Map
- [ ] Note the exact error message if any

---

## 💡 **Pro Tips**

### **Tip 1: Keep USB Connected**
Even with wireless debugging, keep USB connected for best performance.

### **Tip 2: Use Terminal for Logs**
Terminal shows cleaner logs than Xcode console.

### **Tip 3: Monitor Battery**
Debug builds drain battery faster. Keep iPhone charged.

### **Tip 4: Clear Cache**
If issues persist:
```bash
flutter clean
flutter pub get
flutter run --flavor prod --debug
```

### **Tip 5: Use Release Mode for Testing**
For performance testing:
```bash
flutter run --flavor prod --release
```
Note: Release mode has limited debugging.

---

## 🚀 **Ready to Debug!**

Now you can:

1. ✅ Run app on real iPhone
2. ✅ See all console logs in Terminal
3. ✅ Debug Rewards Map issue
4. ✅ Test all features on actual device

**Just run:**
```bash
cd "/Users/chirag/Downloads/FlutterApp-Centa--master 2"
flutter run --flavor prod --debug
```

And check the console for detailed logs! 🔍

---

## 📞 **Need Help?**

If you encounter issues:

1. Share the output of `flutter devices`
2. Share the console logs (🌍 and 📍 emojis)
3. Share any error messages
4. Let me know what screen you're testing

I'll help you resolve it! 🚀

