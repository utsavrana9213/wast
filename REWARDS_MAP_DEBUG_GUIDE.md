# 🗺️ Rewards Map - Debugging Guide

## ⚠️ Issue: "Failed to load rewards data"

You're experiencing an issue where the Rewards Map screen shows "failed to load rewards data" on your iOS device. Let's debug this step-by-step.

---

## 🔍 **Possible Causes**

### **1. Missing Location Permissions** ✅
The app needs location permissions to get your current position and fetch nearby rewards.

**Check:**
- Go to iOS Settings → Centavizer → Location
- Ensure it's set to "While Using the App" or "Always"

**Symptoms if this is the issue:**
- Error message: "Location permissions are denied"
- Error message: "Location services are disabled"

---

### **2. Missing or Empty Latitude/Longitude** 🌍
The API requires your current location (lat/long) to fetch nearby rewards.

**Technical Details:**
```dart
API Endpoint: /nearbyRewards?long=<longitude>&lat=<latitude>&distance=20000
```

**Check the logs:**
When you open the Rewards Map, you should see:
```
🌍 Fetching nearby rewards:
  URL: https://api.example.com/nearbyRewards?long=-122.4194&lat=37.7749&distance=20000
  Latitude: 37.7749
  Longitude: -122.4194
```

**If you see:**
```
  Latitude: (empty or 0.0)
  Longitude: (empty or 0.0)
```
**Then the location is not being captured correctly!**

**Fix:**
1. Ensure location services are enabled
2. Grant location permissions
3. Wait for the "Getting your location..." screen to complete

---

### **3. Backend Data Issues** 💾

The backend might not have any rewards data for your current location.

**API Response Structure:**
```json
{
  "success": true,
  "status": 200,
  "message": "Nearby rewards fetched successfully",
  "data": [
    {
      "_id": "reward123",
      "name": "Coffee Shop Reward",
      "type": "coins",
      "coins": 50,
      "image": "https://...",
      "description": "Get 50 coins at local coffee shop",
      "locations": [
        {
          "place": "Starbucks Downtown",
          "lat": 37.7749,
          "long": -122.4194,
          "distanceInMeters": 1500,
          "distanceInKm": 1.5
        }
      ],
      "issuedAt": "2024-01-15T10:30:00Z"
    }
  ]
}
```

**Check the logs for:**
```
📍 NearByReward API Response:
  Success: true
  Status: 200
  Message: Nearby rewards fetched successfully
  Data count: 0
```

**If `Data count: 0`**, the backend has no rewards for your location!

**Backend Requirements:**
1. ✅ Rewards must be created in the backend admin panel
2. ✅ Rewards must have valid `locations` array with lat/long
3. ✅ Rewards must be within 20km of your current location (API searches within 20,000 meters)
4. ✅ Rewards must have `type` field ("coins", "discount", or "badge")

---

### **4. API Authentication Issues** 🔐

The API requires authentication. If the token is invalid or expired, the request will fail.

**Check the logs for:**
```
❌ NearByReward API Exception: 401 Unauthorized
```
or
```
❌ NearByReward API returned success=false
```

**Fix:**
- Sign out and sign in again
- Check if your account is active

---

### **5. Network Issues** 📡

The app might not have internet connectivity or the backend API might be down.

**Check the logs for:**
```
❌ NearByReward API Exception: SocketException: Network is unreachable
```
or
```
❌ NearByReward API Exception: TimeoutException
```

**Fix:**
- Ensure your device has internet connection
- Try switching between WiFi and cellular data
- Check if the backend API is accessible

---

## 🧪 **How to Debug (Step-by-Step)**

### **Step 1: Run the App in Debug Mode**

```bash
cd "/Users/chirag/Downloads/FlutterApp-Centa--master 2"
flutter run --flavor prod --debug
```

### **Step 2: Navigate to Rewards Map**

1. Open the app
2. Go to Home screen
3. Navigate to "Rewards Map" or "Nearby Rewards"

### **Step 3: Check Console Logs**

Look for these log messages in order:

**Location Initialization:**
```
🌍 Fetching nearby rewards:
  URL: <API_URL>
  Latitude: <your_lat>
  Longitude: <your_long>
```

**API Response:**
```
📍 NearByReward API Response:
  Success: <true/false>
  Status: <status_code>
  Message: <message>
  Data count: <number_of_rewards>
```

**Errors (if any):**
```
❌ NearByReward API Exception: <error_details>
```

### **Step 4: Analyze the Logs**

| Log Message | What It Means | Action |
|-------------|---------------|--------|
| `Latitude: 0.0` or empty | Location not captured | Check permissions, GPS enabled |
| `Success: false` | API returned error | Check backend, authentication |
| `Data count: 0` | No rewards nearby | Add rewards in backend within 20km |
| `Exception: 401` | Auth token invalid | Re-login |
| `Exception: SocketException` | No internet | Check connectivity |
| `Exception: TimeoutException` | API timeout | Check backend server |

---

## 🛠️ **Backend Checklist**

To ensure the backend has the correct data, verify:

### **1. Check Nearby Rewards Collection**

**Sample Document Structure:**
```javascript
{
  "_id": "reward_id_123",
  "name": "Sample Reward",
  "type": "coins",  // Required: "coins", "discount", or "badge"
  "coins": 50,
  "image": "https://example.com/reward.jpg",
  "description": "Earn 50 coins by visiting this location",
  "badgeId": null,  // If type is "badge"
  "badgeTitle": null,
  "badgeImage": null,
  "discountAmmount": null,  // If type is "discount"
  "discountBrands": [],
  "discountexpieryDate": null,
  "issuedAt": "2024-10-11T10:00:00Z",
  "locations": [  // Required: Must have at least one location
    {
      "place": "Central Park",
      "lat": 40.785091,  // Required: Valid latitude
      "long": -73.968285,  // Required: Valid longitude
      "distanceInMeters": null,  // Calculated by backend
      "distanceInKm": null  // Calculated by backend
    }
  ],
  "createdAt": "2024-10-11T10:00:00Z",
  "updatedAt": "2024-10-11T10:00:00Z"
}
```

### **2. Verify API Endpoint**

**Test the API manually:**
```bash
curl -X GET 'https://YOUR_API_URL/nearbyRewards?long=-122.4194&lat=37.7749&distance=20000' \
  -H 'Authorization: Bearer YOUR_TOKEN'
```

**Expected Response:**
```json
{
  "success": true,
  "status": 200,
  "message": "Nearby rewards fetched successfully",
  "data": [...]
}
```

### **3. Check Database Query**

The backend should:
1. ✅ Accept `lat`, `long`, and `distance` query parameters
2. ✅ Use geospatial query to find rewards within specified distance
3. ✅ Return rewards sorted by distance (closest first)
4. ✅ Include valid location data with lat/long for each reward

---

## 🚀 **Quick Fixes**

### **If Location is Missing:**
```dart
// The app stores location in SharedPreferences
StorageHelper().setLat('37.7749');
StorageHelper().setLong('-122.4194');
```

### **If Backend Has No Data:**
```javascript
// Add sample reward via backend admin
{
  "name": "Test Reward",
  "type": "coins",
  "coins": 100,
  "description": "Test reward for debugging",
  "locations": [
    {
      "place": "Test Location",
      "lat": YOUR_DEVICE_LATITUDE,
      "long": YOUR_DEVICE_LONGITUDE
    }
  ],
  "issuedAt": new Date().toISOString()
}
```

### **If API is Failing:**
1. Check backend server logs
2. Verify authentication middleware
3. Ensure geospatial index on `locations.lat` and `locations.long`
4. Check CORS settings for mobile app

---

## 📱 **Testing on Real iOS Device**

### **Important iOS Considerations:**

1. **Location Services:**
   - Go to Settings → Privacy & Security → Location Services
   - Ensure it's ON
   - Find Centavizer in the list
   - Set to "While Using the App"

2. **Background App Refresh:**
   - Settings → General → Background App Refresh
   - Ensure it's ON for Centavizer

3. **Network Permissions:**
   - The app needs to access the internet
   - Check if you're behind a VPN or firewall

4. **GPS Accuracy:**
   - Make sure you're outdoors or near a window
   - GPS can be inaccurate indoors

---

## 🔧 **Enhanced Debugging (Added)**

I've added enhanced logging to help you debug. When you run the app, you'll now see detailed logs:

**New Logs Added:**
1. API URL with exact lat/long values
2. API response success/failure status
3. Number of rewards returned
4. Detailed error messages with exceptions

**To see these logs:**
1. Run app in debug mode
2. Navigate to Rewards Map
3. Check Xcode console or Flutter debug console
4. Look for emoji-prefixed messages: 🌍, 📍, ❌

---

## 📋 **Summary**

**Most Common Issues:**
1. ❌ Location permissions not granted → Grant in iOS Settings
2. ❌ No backend data within 20km → Add test rewards near your location
3. ❌ Invalid lat/long (0.0 or empty) → Ensure location services are working
4. ❌ API authentication failure → Re-login to app

**Next Steps:**
1. Run the app with the enhanced logging
2. Navigate to Rewards Map
3. Share the console logs with me
4. I'll help you identify the exact issue!

---

## 💡 **Example: Adding Test Reward**

If you want to test with a reward near your current location:

**Step 1: Get Your Current Location**
- Open Rewards Map (it will show error)
- Check logs for your lat/long values
- Example: `Latitude: 37.7749, Longitude: -122.4194`

**Step 2: Add Reward in Backend**
```javascript
POST /api/admin/rewards
{
  "name": "Debug Test Reward",
  "type": "coins",
  "coins": 100,
  "description": "Test reward for debugging map",
  "image": "https://example.com/test-reward.png",
  "locations": [
    {
      "place": "Your Current Location",
      "lat": 37.7749,  // Use your actual lat
      "long": -122.4194  // Use your actual long
    }
  ],
  "issuedAt": "2024-10-11T10:00:00Z"
}
```

**Step 3: Refresh Map**
- Tap the refresh button (floating action button)
- The reward should now appear!

---

## 📞 **Need More Help?**

Run the app in debug mode and share these logs with me:
1. The entire console output when navigating to Rewards Map
2. Your device's location settings status
3. Whether the homepage "Nearby Rewards" section works or not

I'll help you resolve the issue! 🚀

