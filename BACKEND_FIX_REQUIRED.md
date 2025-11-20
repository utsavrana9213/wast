# ⚠️ URGENT: Backend Fix Required for Rewards Map

## 🔴 **Issue:**
The `/api/nearbyRewards` endpoint is causing the iOS app to crash with this error:
```
❌ NearByReward API Exception: type 'int' is not a subtype of type 'double?'
```

**API URL:** `https://api.centavizer.com/api/nearbyRewards?long=77.16896144691891&lat=28.500124664141428&distance=20000`

---

## 🔍 **Root Cause:**
After switching from Google Places API to the new location service, some numeric fields in the API response are being returned as **integers** instead of **doubles/floats**.

Flutter's data model expects these fields to always be `double` (floating-point numbers), but the backend is sometimes returning them as `int` (whole numbers).

---

## 📋 **Fields That MUST Be Doubles:**

In the `locations` array of each reward item, these fields **must always be returned as floating-point numbers with decimals**:

```json
{
  "success": true,
  "status": 200,
  "message": "Nearby Rewards fetched successfully",
  "data": [
    {
      "_id": "reward123",
      "name": "Discount Reward",
      "locations": [
        {
          "place": "Store Name",
          "lat": 28.500112,          // ❌ Backend is returning: 28 or 28 (int)
                                      // ✅ Must return: 28.0 or 28.500112 (double)
          
          "long": 77.168954,         // ❌ Backend is returning: 77 (int)
                                      // ✅ Must return: 77.0 or 77.168954 (double)
          
          "distanceInMeters": 1500.0,  // ❌ Backend is returning: 1500 (int)
                                        // ✅ Must return: 1500.0 (double)
          
          "distanceInKm": 1.5           // ❌ Backend is returning: 1 (int)
                                        // ✅ Must return: 1.0 or 1.5 (double)
        }
      ]
    }
  ]
}
```

---

## 🔧 **Backend Fix Instructions:**

### **Option 1: Type Casting (Recommended)**
Ensure all numeric fields are explicitly converted to `float` or `double` before returning:

**Node.js/JavaScript:**
```javascript
// In your API controller for /api/nearbyRewards

// ❌ BAD - May return integers
const location = {
  place: store.place,
  lat: store.lat,
  long: store.long,
  distanceInMeters: calculatedDistance,
  distanceInKm: calculatedDistance / 1000
};

// ✅ GOOD - Always returns doubles
const location = {
  place: store.place,
  lat: parseFloat(store.lat),
  long: parseFloat(store.long),
  distanceInMeters: parseFloat(calculatedDistance),
  distanceInKm: parseFloat(calculatedDistance / 1000)
};
```

**Python/Django:**
```python
# ❌ BAD
location = {
    'place': store.place,
    'lat': store.lat,
    'long': store.long,
    'distanceInMeters': calculated_distance,
    'distanceInKm': calculated_distance / 1000
}

# ✅ GOOD
location = {
    'place': store.place,
    'lat': float(store.lat),
    'long': float(store.long),
    'distanceInMeters': float(calculated_distance),
    'distanceInKm': float(calculated_distance / 1000)
}
```

---

### **Option 2: Database Schema Fix**
Update your MongoDB/Database schema to ensure these fields are stored as `Double` (not `Int`):

**MongoDB Schema:**
```javascript
const locationSchema = new mongoose.Schema({
  place: String,
  lat: { type: Number, required: true },      // Must be Number, not Integer
  long: { type: Number, required: true },     // Must be Number, not Integer
  distanceInMeters: Number,
  distanceInKm: Number
});
```

**Ensure when saving:**
```javascript
// When storing in database
location.lat = parseFloat(location.lat);
location.long = parseFloat(location.long);
location.distanceInMeters = parseFloat(location.distanceInMeters);
location.distanceInKm = parseFloat(location.distanceInKm);
```

---

### **Option 3: Aggregation Pipeline Fix**
If using MongoDB aggregation to calculate distances:

```javascript
// In your aggregation pipeline
{
  $project: {
    _id: 1,
    name: 1,
    locations: {
      $map: {
        input: "$locations",
        as: "loc",
        in: {
          place: "$$loc.place",
          lat: { $toDouble: "$$loc.lat" },           // Force to double
          long: { $toDouble: "$$loc.long" },         // Force to double
          distanceInMeters: { $toDouble: "$$loc.distanceInMeters" },
          distanceInKm: { $toDouble: "$$loc.distanceInKm" }
        }
      }
    }
  }
}
```

---

## ✅ **Expected API Response Format:**

After the fix, the response should look like this:

```json
{
  "success": true,
  "status": 200,
  "message": "Nearby Rewards fetched successfully",
  "data": [
    {
      "_id": "673a8e63c38c6f9f4e820620",
      "name": "10% Discount",
      "locations": [
        {
          "place": "Nike Store - Connaught Place",
          "lat": 28.6328,          // ✅ Has decimal (or 28.0)
          "long": 77.2197,         // ✅ Has decimal (or 77.0)
          "distanceInMeters": 1500.0,  // ✅ Has decimal
          "distanceInKm": 1.5          // ✅ Has decimal
        }
      ]
    }
  ]
}
```

**NOT like this:**
```json
{
  "locations": [
    {
      "lat": 28,          // ❌ INTEGER - Will crash app
      "long": 77,         // ❌ INTEGER - Will crash app
      "distanceInMeters": 1500,  // ❌ INTEGER - Will crash app
      "distanceInKm": 1          // ❌ INTEGER - Will crash app
    }
  ]
}
```

---

## 🧪 **How to Test:**

1. **Manual API Test:**
   ```bash
   curl "https://api.centavizer.com/api/nearbyRewards?long=77.16896144691891&lat=28.500124664141428&distance=20000" \
     -H "Authorization: Bearer YOUR_TOKEN"
   ```

2. **Verify Response:**
   - Check that ALL numeric fields have a decimal point (e.g., `28.0` not `28`)
   - Use JSON validator to check data types

3. **Test in App:**
   - Once backend is fixed, the iOS app should load Rewards Map without errors
   - You should see: `✅ Data count: [number > 0]` in logs

---

## 📞 **Urgency:**
This is blocking the **Rewards Map feature** on all iOS devices. Users cannot see nearby rewards.

---

## ✅ **Confirmation:**
Once fixed, please notify so we can test and verify the Rewards Map is working on iOS devices.

---

## 📊 **REAL EXAMPLES FROM PRODUCTION:**

### **Actual API Calls That Are Failing:**

1. **URL:** `https://api.centavizer.com/api/nearbyRewards?long=77.16896144691891&lat=28.500124664141428&distance=20000`
   - **Result:** ❌ Crash with "type 'int' is not a subtype of type 'double?'"

2. **URL:** `https://api.centavizer.com/api/nearbyRewards?long=77.16897064389867&lat=28.50009401715785&distance=20000`
   - **Result:** ❌ Crash with "type 'int' is not a subtype of type 'double?'"

3. **URL:** `https://api.centavizer.com/api/nearbyRewards?long=77.16895743753165&lat=28.50010686658887&distance=20000`
   - **Result:** ❌ Crash with "type 'int' is not a subtype of type 'double?'"

**User:** `68529683222a9fb226da75d2` (Testing on iPhone 13 Pro Max)

---

### **Example of What Backend Is Currently Returning (BROKEN):**

```json
{
  "success": true,
  "status": 200,
  "message": "Nearby Rewards fetched successfully",
  "data": [
    {
      "_id": "673a8e63c38c6f9f4e820620",
      "name": "10% Off Nike Shoes",
      "locations": [
        {
          "place": "Nike Store CP",
          "lat": 28,                    // ❌ INTEGER - This crashes the app!
          "long": 77,                   // ❌ INTEGER - This crashes the app!
          "distanceInMeters": 1500,     // ❌ INTEGER - This crashes the app!
          "distanceInKm": 1             // ❌ INTEGER - This crashes the app!
        }
      ]
    }
  ]
}
```

---

### **Example of What Backend MUST Return (FIXED):**

```json
{
  "success": true,
  "status": 200,
  "message": "Nearby Rewards fetched successfully",
  "data": [
    {
      "_id": "673a8e63c38c6f9f4e820620",
      "name": "10% Off Nike Shoes",
      "locations": [
        {
          "place": "Nike Store CP",
          "lat": 28.0,                  // ✅ DOUBLE - Works perfectly!
          "long": 77.0,                 // ✅ DOUBLE - Works perfectly!
          "distanceInMeters": 1500.0,   // ✅ DOUBLE - Works perfectly!
          "distanceInKm": 1.5           // ✅ DOUBLE - Works perfectly!
        }
      ]
    }
  ]
}
```

**OR with actual coordinates:**

```json
{
  "locations": [
    {
      "place": "Nike Store CP",
      "lat": 28.6328,                   // ✅ DOUBLE with decimals
      "long": 77.2197,                  // ✅ DOUBLE with decimals
      "distanceInMeters": 1532.8,       // ✅ DOUBLE with decimals
      "distanceInKm": 1.5328            // ✅ DOUBLE with decimals
    }
  ]
}
```

---

## 🧪 **Test These Exact URLs After Fix:**

Run these commands to verify the fix:

```bash
# Test 1
curl "https://api.centavizer.com/api/nearbyRewards?long=77.16896144691891&lat=28.500124664141428&distance=20000" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  | jq '.data[0].locations[0]'

# Expected output (all numbers should have decimal points):
# {
#   "place": "...",
#   "lat": 28.0,
#   "long": 77.0,
#   "distanceInMeters": 1500.0,
#   "distanceInKm": 1.5
# }

# Test 2
curl "https://api.centavizer.com/api/nearbyRewards?long=77.16897064389867&lat=28.50009401715785&distance=20000" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  | jq '.data[0].locations[0]'
```

---

## 📍 **Test User Details:**

- **User ID:** `68529683222a9fb226da75d2`
- **Device:** iPhone 13 Pro Max (CS@01)
- **Location:** Delhi, India (lat: ~28.5, long: ~77.16)
- **iOS Version:** 18.5

Once the backend fix is deployed, this user should be able to open the Rewards Map and see nearby rewards without any crashes.

