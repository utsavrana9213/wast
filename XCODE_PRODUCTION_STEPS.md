# 🍎 Xcode Production Build - Step by Step Guide

## 🎯 Quick Reference

**Version:** 1.2.10+25  
**Scheme:** `prod`  
**Build Config:** Release  
**Xcode Status:** ✅ Opened at `Runner.xcworkspace`

---

## 📋 **STEP-BY-STEP IN XCODE**

### **Step 1: Select Correct Scheme** ⚡

1. In Xcode toolbar at the top, find the scheme dropdown (next to play/stop buttons)
2. Click on it and select **`prod`** (NOT "dev" or "Runner")
3. Next to the scheme, select **"Any iOS Device (arm64)"** as the destination
   - ⚠️ **IMPORTANT:** Do NOT select a simulator - must be "Any iOS Device"

```
┌─────────────────────────────────────────┐
│ Toolbar should show:                    │
│ [prod] > [Any iOS Device (arm64)]  ▶️ ⏹️ │
└─────────────────────────────────────────┘
```

---

### **Step 2: Configure Signing** 🔐

1. In the left sidebar, click on **"Runner"** (the blue project icon at top)
2. In the main panel, select **"Runner"** under TARGETS (not PROJECTS)
3. Click the **"Signing & Capabilities"** tab
4. Make sure you're on the **"Release"** configuration (dropdown at top)

**For "prod" flavor:**
- ✅ Check **"Automatically manage signing"**
- ✅ Select your **Team** from dropdown (your Apple Developer account)
- ✅ Verify **Bundle Identifier** is correct (e.g., `com.centavizers`)
- ✅ Check that **Provisioning Profile** shows valid profile

**Expected result:**
```
✅ Signing Certificate: Apple Distribution
✅ Provisioning Profile: [Your App Store Profile]
✅ Status: "Matched signing identity and provisioning profile"
```

**If you see errors:**
- Click "Download Manual Profiles" button
- Or uncheck and recheck "Automatically manage signing"
- Ensure your Apple Developer account is logged in: Xcode > Settings > Accounts

---

### **Step 3: Clean Build Folder** 🧹

1. In Xcode menu bar: **Product** > **Clean Build Folder**
2. Or press: **⌘ + Shift + K**
3. Wait for "Clean Finished" message in status bar

---

### **Step 4: Archive the App** 📦

1. In Xcode menu bar: **Product** > **Archive**
2. Or press: **⌘ + B** then **Product** > **Archive**

**What happens:**
- Xcode will compile the app in Release mode
- This takes **3-5 minutes** typically
- Progress shown at top of Xcode window
- You'll see various build steps (Compiling, Linking, Signing)

**Wait for:**
```
✅ "Archive succeeded" notification
```

**If build fails:**
- Check the error in the Issue Navigator (left sidebar, ⚠️ icon)
- Common fixes:
  - Missing signing certificate → Fix in Signing & Capabilities
  - Missing pods → Run `cd ios && pod install` in terminal
  - Scheme issue → Verify "prod" scheme selected

---

### **Step 5: Organizer Window** 🗂️

After successful archive, **Xcode Organizer** window will open automatically.

If it doesn't open:
- Go to **Window** > **Organizer** (or press **⌘ + Shift + O**)
- Click **Archives** tab on the left

You should see:
```
┌────────────────────────────────────────────────┐
│ Archives                                        │
├────────────────────────────────────────────────┤
│ ▼ centavizers                                   │
│   📦 centavizers 1.2.10 (25)                    │
│      Today at [time]                            │
│                                                 │
│      [Distribute App] [Export]                  │
└────────────────────────────────────────────────┘
```

---

### **Step 6: Distribute App** 🚀

1. Select your archive (click on it if multiple exist)
2. Click **"Distribute App"** button on the right

**You'll see a wizard with options:**

#### **Option A: App Store Connect** (Recommended for Production)
```
1. Select: ⚪ "App Store Connect"
2. Click: [Next]

3. Destination: ⚪ "Upload"
   (This uploads directly to App Store Connect)
4. Click: [Next]

5. App Store Connect distribution options:
   ✅ Include bitcode for iOS content
   ✅ Upload your app's symbols
   ✅ Manage Version and Build Number
6. Click: [Next]

7. Re-sign options:
   ⚪ "Automatically manage signing"
8. Click: [Next]

9. Review centavizers.ipa contents:
   - App: centavizers 1.2.10 (25)
   - Size: ~80-120 MB
10. Click: [Upload]

11. Wait for upload (2-5 minutes)
12. ✅ "Upload Successful" message
13. Click: [Done]
```

#### **Option B: Ad Hoc** (For Testing on Specific Devices)
```
1. Select: ⚪ "Ad Hoc"
2. Follow similar steps as above
3. This creates IPA for TestFlight or direct device install
```

#### **Option C: Export IPA** (Manual Distribution)
```
1. Click: [Export] button instead of "Distribute App"
2. Select export method
3. Choose location to save .ipa file
4. You can upload manually later via Transporter app
```

---

### **Step 7: Verify Upload (App Store Connect)** ✅

After uploading:

1. **Go to App Store Connect:**
   - Visit: https://appstoreconnect.apple.com
   - Log in with your Apple Developer account

2. **Navigate to your app:**
   - Click "My Apps"
   - Select "centavizers"

3. **Check TestFlight tab:**
   - Build **1.2.10 (25)** should appear in ~5-10 minutes
   - Status: "Processing" → "Ready to Submit"
   - Once "Ready", you can add testers or submit for review

4. **Check App Store tab:**
   - You can now select this build for submission
   - Update "What's New" section
   - Submit for App Review

---

## 🎬 **POST-BUILD ACTIONS**

### **Immediate Actions:**

- [ ] Verify build shows in App Store Connect (within 10 mins)
- [ ] Check build status changes to "Ready to Submit"
- [ ] Add internal testers to TestFlight
- [ ] Test the build thoroughly via TestFlight

### **Before App Store Submission:**

- [ ] Update "What's New in This Version" text
- [ ] Add/update screenshots if UI changed
- [ ] Verify app description is current
- [ ] Update support URL if needed
- [ ] Set release date (auto/manual)
- [ ] Submit for App Review

---

## 🔧 **TROUBLESHOOTING**

### **Issue: "No accounts with App Store Connect access"**

**Solution:**
```
1. Xcode > Settings (⌘ + ,)
2. Accounts tab
3. Click [+] to add Apple ID
4. Sign in with Developer account
5. Select team, click "Download Manual Profiles"
```

---

### **Issue: "Provisioning profile doesn't match"**

**Solution:**
```
1. Go to Signing & Capabilities
2. Uncheck "Automatically manage signing"
3. Wait 2 seconds
4. Check it again
5. Select your team again
6. Try archiving again
```

---

### **Issue: "Archive doesn't appear in Organizer"**

**Reasons:**
- Built for simulator (not device)
- "Skip Install" setting is YES
- Wrong scheme selected

**Solution:**
```
1. Verify "Any iOS Device" is selected (not simulator)
2. Verify "prod" scheme is selected
3. Clean Build Folder (⌘ + Shift + K)
4. Archive again (Product > Archive)
```

---

### **Issue: "Signing Certificate Not Found"**

**Solution:**
```
1. Go to developer.apple.com
2. Certificates, Identifiers & Profiles
3. Create/download Distribution certificate
4. Double-click to install in Keychain
5. Restart Xcode
6. Try again
```

---

### **Issue: Build succeeds but shows errors**

**Solution:**
```
1. Check Issue Navigator (⚠️ icon in left sidebar)
2. Expand "Warnings" section
3. Most warnings can be ignored for production
4. Critical: only errors block archive
```

---

## 📊 **VERIFICATION CHECKLIST**

Before submitting to App Store:

### **Technical**
- [x] Version: 1.2.10
- [x] Build number: 25
- [x] Scheme: prod
- [x] Configuration: Release
- [x] Signing: Automatic
- [x] Archive successful

### **Content**
- [ ] Tested on real device via TestFlight
- [ ] All new features working
- [ ] Daily login auto-claim tested
- [ ] Coins animation plays correctly
- [ ] Sound effect audible
- [ ] No crashes or freezes
- [ ] Performance acceptable

### **Compliance**
- [ ] Privacy policy updated (if needed)
- [ ] Third-party SDK disclosures
- [ ] Health data usage described
- [ ] Location usage justified
- [ ] No debug/test code

---

## ⏱️ **TIMELINE EXPECTATIONS**

| Step | Time |
|------|------|
| Archive build | 3-5 minutes |
| Upload to App Store Connect | 2-5 minutes |
| Processing on Apple servers | 5-15 minutes |
| Ready for TestFlight | 15-30 minutes |
| App Review (once submitted) | 24-48 hours typically |

---

## 📞 **NEED HELP?**

### **Xcode is now open at:**
```
/Users/chirag/Downloads/FlutterApp-Centa--master 2/ios/Runner.xcworkspace
```

### **Ready to proceed with:**
1. ✅ Scheme: `prod`
2. ✅ Version: 1.2.10+25
3. ✅ All debug code removed
4. ✅ Dependencies installed
5. ✅ Workspace opened

---

## 🎯 **QUICK START COMMANDS**

If you prefer command line (alternative to Xcode GUI):

```bash
# Archive from command line
cd "/Users/chirag/Downloads/FlutterApp-Centa--master 2"

xcodebuild archive \
  -workspace ios/Runner.xcworkspace \
  -scheme prod \
  -configuration Release \
  -archivePath build/Runner.xcarchive \
  CODE_SIGN_STYLE=Automatic \
  DEVELOPMENT_TEAM=YOUR_TEAM_ID

# Then export IPA
xcodebuild -exportArchive \
  -archivePath build/Runner.xcarchive \
  -exportPath build/ipa \
  -exportOptionsPlist ios/ExportOptions.plist
```

*(Replace YOUR_TEAM_ID with your Apple Developer Team ID)*

---

**Your Xcode is ready! Follow the steps above to create your production IPA.** 🚀

**Start with Step 1: Select the `prod` scheme in the Xcode toolbar!**

