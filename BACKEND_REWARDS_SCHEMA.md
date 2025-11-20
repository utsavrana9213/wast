# 🗄️ Backend Rewards Schema - Reference Guide

## 📊 **Database Schema for Nearby Rewards**

This document describes the exact data structure required by the backend for the Rewards Map feature to work.

---

## 🎯 **Rewards Collection Schema**

### **Collection Name:** `nearbyRewards` or `rewards`

### **Required Fields:**

```javascript
{
  "_id": ObjectId | String,  // Unique reward ID
  "name": String,            // REQUIRED: Reward name (e.g., "Coffee Shop Reward")
  "type": String,            // REQUIRED: "coins" | "discount" | "badge"
  "locations": Array,        // REQUIRED: Must have at least one location with lat/long
  
  // Optional fields (depending on type)
  "coins": Number,           // Required if type = "coins"
  "image": String,           // Optional: Image URL
  "description": String,     // Optional: Reward description
  "badgeId": String,         // Required if type = "badge"
  "badgeTitle": String,      // Optional: Badge title
  "badgeImage": String,      // Optional: Badge image URL
  "discountAmmount": Number, // Required if type = "discount"
  "discountBrands": Array,   // Optional: List of brands for discount
  "discountexpieryDate": Date, // Optional: Expiry date for discount
  "issuedAt": Date,          // Optional: When reward was issued
  "createdAt": Date,         // Optional: Document creation timestamp
  "updatedAt": Date          // Optional: Document update timestamp
}
```

---

## 📍 **Locations Array Structure**

Each reward must have a `locations` array with at least one location:

```javascript
"locations": [
  {
    "place": String,           // REQUIRED: Location name (e.g., "Starbucks Downtown")
    "lat": Number,             // REQUIRED: Latitude (-90 to 90)
    "long": Number,            // REQUIRED: Longitude (-180 to 180)
    "distanceInMeters": Number, // Optional: Calculated by backend
    "distanceInKm": Number      // Optional: Calculated by backend
  }
]
```

⚠️ **IMPORTANT:** 
- `lat` and `long` must be valid numbers
- `lat` range: -90 to 90
- `long` range: -180 to 180
- Cannot be null, undefined, or 0.0

---

## 📝 **Sample Documents**

### **Example 1: Coins Reward**

```javascript
{
  "_id": "reward_001",
  "name": "Central Park Jogger",
  "type": "coins",
  "coins": 100,
  "image": "https://example.com/images/park-jogger.jpg",
  "description": "Complete a 5km run in Central Park to earn 100 coins!",
  "badgeId": null,
  "badgeTitle": null,
  "badgeImage": null,
  "discountAmmount": null,
  "discountBrands": null,
  "discountexpieryDate": null,
  "issuedAt": "2024-10-11T10:00:00.000Z",
  "locations": [
    {
      "place": "Central Park, New York",
      "lat": 40.785091,
      "long": -73.968285,
      "distanceInMeters": null,
      "distanceInKm": null
    }
  ],
  "createdAt": "2024-10-11T10:00:00.000Z",
  "updatedAt": "2024-10-11T10:00:00.000Z"
}
```

### **Example 2: Badge Reward**

```javascript
{
  "_id": "reward_002",
  "name": "Golden Gate Walker",
  "type": "badge",
  "coins": null,
  "image": "https://example.com/images/golden-gate.jpg",
  "description": "Walk across the Golden Gate Bridge to earn this exclusive badge!",
  "badgeId": "badge_golden_gate",
  "badgeTitle": "Bridge Walker",
  "badgeImage": "https://example.com/badges/golden-gate-badge.png",
  "discountAmmount": null,
  "discountBrands": null,
  "discountexpieryDate": null,
  "issuedAt": "2024-10-11T12:00:00.000Z",
  "locations": [
    {
      "place": "Golden Gate Bridge, San Francisco",
      "lat": 37.8199,
      "long": -122.4783,
      "distanceInMeters": null,
      "distanceInKm": null
    }
  ],
  "createdAt": "2024-10-11T12:00:00.000Z",
  "updatedAt": "2024-10-11T12:00:00.000Z"
}
```

### **Example 3: Discount Reward**

```javascript
{
  "_id": "reward_003",
  "name": "Starbucks 20% Off",
  "type": "discount",
  "coins": null,
  "image": "https://example.com/images/starbucks-discount.jpg",
  "description": "Get 20% off your purchase at participating Starbucks locations!",
  "badgeId": null,
  "badgeTitle": null,
  "badgeImage": null,
  "discountAmmount": 20,
  "discountBrands": [
    {
      "label": "Starbucks",
      "value": "starbucks",
      "region": "US"
    }
  ],
  "discountexpieryDate": "2024-12-31T23:59:59.000Z",
  "issuedAt": "2024-10-11T14:00:00.000Z",
  "locations": [
    {
      "place": "Starbucks Downtown",
      "lat": 37.7749,
      "long": -122.4194,
      "distanceInMeters": null,
      "distanceInKm": null
    },
    {
      "place": "Starbucks Union Square",
      "lat": 37.7879,
      "long": -122.4075,
      "distanceInMeters": null,
      "distanceInKm": null
    }
  ],
  "createdAt": "2024-10-11T14:00:00.000Z",
  "updatedAt": "2024-10-11T14:00:00.000Z"
}
```

---

## 🔍 **API Query Details**

### **GET /nearbyRewards**

**Query Parameters:**
```
?lat=<latitude>&long=<longitude>&distance=<meters>
```

**Example:**
```
GET /nearbyRewards?lat=37.7749&long=-122.4194&distance=20000
```

**Backend Logic Required:**

```javascript
// Pseudo-code for backend
function getNearbyRewards(lat, long, distance) {
  // 1. Find all rewards with locations within specified distance
  const rewards = await Rewards.find({
    'locations': {
      $geoWithin: {
        $centerSphere: [[long, lat], distance / 6371000] // Convert meters to radians
      }
    }
  });
  
  // 2. For each reward, calculate distance to each location
  rewards.forEach(reward => {
    reward.locations.forEach(location => {
      const distanceInMeters = calculateDistance(
        lat, long, 
        location.lat, location.long
      );
      location.distanceInMeters = distanceInMeters;
      location.distanceInKm = distanceInMeters / 1000;
    });
  });
  
  // 3. Sort by distance (closest first)
  rewards.sort((a, b) => {
    const distA = Math.min(...a.locations.map(l => l.distanceInKm));
    const distB = Math.min(...b.locations.map(l => l.distanceInKm));
    return distA - distB;
  });
  
  return {
    success: true,
    status: 200,
    message: "Nearby rewards fetched successfully",
    data: rewards
  };
}
```

---

## 🗺️ **Geospatial Index (MongoDB)**

For optimal performance, create a geospatial index:

```javascript
db.rewards.createIndex({ 
  "locations.coordinates": "2dsphere" 
});
```

Or if using lat/long directly:

```javascript
db.rewards.createIndex({ 
  "locations.lat": 1,
  "locations.long": 1
});
```

---

## ✅ **Data Validation Checklist**

Before deploying rewards to production, verify:

### **Required Fields:**
- [x] `name` is not empty
- [x] `type` is one of: "coins", "discount", "badge"
- [x] `locations` array has at least one item
- [x] Each location has valid `lat` and `long`
- [x] `lat` is between -90 and 90
- [x] `long` is between -180 and 180

### **Type-Specific Fields:**
- [x] If `type = "coins"`, `coins` field has a positive number
- [x] If `type = "badge"`, `badgeId` is not empty
- [x] If `type = "discount"`, `discountAmmount` is not empty

### **Optional But Recommended:**
- [x] `image` URL is valid and accessible
- [x] `description` provides helpful context
- [x] `issuedAt` date is in ISO 8601 format
- [x] `discountexpieryDate` (if discount) is in the future

---

## 🧪 **Test Data Generator**

Use this script to generate test rewards near a specific location:

```javascript
function generateTestReward(baseLat, baseLong, index) {
  // Add small random offset to create nearby rewards
  const latOffset = (Math.random() - 0.5) * 0.01; // ~1km radius
  const longOffset = (Math.random() - 0.5) * 0.01;
  
  return {
    _id: `test_reward_${index}`,
    name: `Test Reward #${index}`,
    type: "coins",
    coins: 50 + (index * 10),
    image: `https://example.com/rewards/test-${index}.jpg`,
    description: `This is test reward number ${index}`,
    badgeId: null,
    badgeTitle: null,
    badgeImage: null,
    discountAmmount: null,
    discountBrands: null,
    discountexpieryDate: null,
    issuedAt: new Date().toISOString(),
    locations: [
      {
        place: `Test Location ${index}`,
        lat: baseLat + latOffset,
        long: baseLong + longOffset,
        distanceInMeters: null,
        distanceInKm: null
      }
    ],
    createdAt: new Date().toISOString(),
    updatedAt: new Date().toISOString()
  };
}

// Generate 10 test rewards near San Francisco
const testRewards = [];
for (let i = 1; i <= 10; i++) {
  testRewards.push(generateTestReward(37.7749, -122.4194, i));
}

// Insert into database
db.rewards.insertMany(testRewards);
```

---

## 🚨 **Common Backend Issues**

### **Issue 1: No Rewards Returned**
**Cause:** No rewards exist within the search radius

**Fix:** Add test rewards near the user's location

---

### **Issue 2: Invalid Coordinates**
**Cause:** `lat`/`long` values are 0, null, or out of range

**Fix:** Validate coordinates before inserting:
```javascript
if (lat < -90 || lat > 90 || long < -180 || long > 180) {
  throw new Error('Invalid coordinates');
}
```

---

### **Issue 3: Distance Calculation Missing**
**Cause:** Backend not calculating `distanceInMeters` and `distanceInKm`

**Fix:** Use Haversine formula or geospatial query to calculate distance

---

### **Issue 4: Slow Query Performance**
**Cause:** Missing geospatial index

**Fix:** Create index on `locations.lat` and `locations.long`

---

## 📞 **Need Help?**

If you're having issues with the backend:

1. **Check if rewards exist:** 
   ```javascript
   db.rewards.countDocuments()
   ```

2. **Check for valid locations:**
   ```javascript
   db.rewards.find({
     'locations.lat': { $exists: true, $ne: null },
     'locations.long': { $exists: true, $ne: null }
   }).count()
   ```

3. **Test geospatial query:**
   ```javascript
   db.rewards.find({
     'locations.lat': { $gte: 37.0, $lte: 38.0 },
     'locations.long': { $gte: -123.0, $lte: -122.0 }
   })
   ```

Share the results with me and I'll help debug! 🚀

