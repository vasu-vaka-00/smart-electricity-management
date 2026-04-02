# 🚀 **QUICK START - NEW FEATURES**

## **Just Added: Work Progress Images + Live Location Tracking**

---

## **⚡ 5-Minute Setup**

### **1. Verify Backend is Running**
```bash
# Make sure backend is running
node backend/sqlite-server.js

# You should see:
# ✅ SERVER READY
# 🌐 API Base URL: http://localhost:5000/api
# 📁 Uploads: http://localhost:5000/uploads
```

### **2. Verify Frontend is Running**
```bash
# In another terminal, from project root
cd frontend
http-server -p 8000

# Visit: http://localhost:8000
```

---

## **📸 Test Work Progress Feature**

### **Via Browser**
1. **Login as Electrician**
   - Go to http://localhost:8000
   - Phone: `+919876543210` (customer) or use your testphone
   - Click Login

2. **Raise a Complaint** (if you haven't)
   - Click "New Complaint" tab
   - Fill form and submit
   - Note the **Complaint ID** (usually 1, 2, 3...)

3. **Upload Work Photo** (Electrician Login)
   - Login as electrician: `+919876543254`
   - Click "📸 Work Progress" tab
   - Enter complaint ID: `1`
   - Select an image file
   - Add description: "Testing work progress"
   - Click "Upload Progress Photo"
   - ✅ Photo uploaded!

4. **View Uploaded Photos**
   - Photos appear below upload form
   - Shows timestamp, electrician name, description
   - Try uploading 2-3 more photos to see gallery

### **Via PowerShell API**
```powershell
# 1. Get token (login as electrician)
$loginBody = @{phone='+919876543254'} | ConvertTo-Json
$loginResponse = Invoke-WebRequest -Uri "http://localhost:5000/api/auth/login" `
    -Method POST -Headers @{"Content-Type"="application/json"} -Body $loginBody
$token = ($loginResponse.Content | ConvertFrom-Json).token

# 2. Upload work image
$form = @{
    workImage = Get-Item "C:\path\to\image.jpg"
    description = "Work in progress"
}
$response = Invoke-WebRequest -Uri "http://localhost:5000/api/complaints/1/work-image" `
    -Method POST -Headers @{"Authorization"="Bearer $token"} -Form $form

# 3. View work images
$getResponse = Invoke-WebRequest -Uri "http://localhost:5000/api/complaints/1/work-images" `
    -Method GET -Headers @{"Authorization"="Bearer $token"}
$getResponse.Content | ConvertFrom-Json | ForEach-Object {
    Write-Host "Photo: $_.imagePath | Time: $_.timestamp | By: $_.electricianName"
}
```

---

## **📍 Test Live Location Tracking**

### **Via Browser**
1. **Login as Electrician**
   - Go to http://localhost:8000
   - Phone: `+919876543254`
   - Click Login

2. **Start Location Tracking**
   - Click "📍 Live Location" tab
   - Enter complaint ID: `1`
   - Click "🟢 Start Tracking Location"
   - **Browser will ask for location permission** - Click "Allow"
   - ✅ Tracking started!

3. **Watch Location Updates**
   - Current location shown at top: `19.0760°, 72.8884°`
   - Location history appears below
   - Shows timestamp and accuracy (±Xm)
   - Updates every 30 seconds automatically

4. **Stop Tracking**
   - Click "🔴 Stop Tracking" button
   - ✅ Tracking stopped, data saved

5. **View Location History**
   - Your location trail shows as a list
   - Each entry has coordinates, time, accuracy
   - All data is saved to database permanently

### **Via PowerShell API**
```powershell
# 1. Get token
$token = "your-jwt-token-here"

# 2. Save current location
$locBody = @{
    latitude = 19.0760
    longitude = 72.8884
    accuracy = 10.5
    complaintId = 1
} | ConvertTo-Json

$locResponse = Invoke-WebRequest -Uri "http://localhost:5000/api/location/update" `
    -Method POST -Headers @{"Authorization"="Bearer $token"; "Content-Type"="application/json"} `
    -Body $locBody
Write-Host "Location saved: " ($locResponse.Content | ConvertFrom-Json).locationId

# 3. Get latest location
$latestResponse = Invoke-WebRequest -Uri "http://localhost:5000/api/complaints/1/live-location" `
    -Method GET -Headers @{"Authorization"="Bearer $token"}
$latestResponse.Content | ConvertFrom-Json | ForEach-Object {
    Write-Host "Current location: $_.latitude, $_.longitude (Accuracy: $_.accuracy m)"
}

# 4. Get location history
$historyResponse = Invoke-WebRequest -Uri "http://localhost:5000/api/complaints/1/location-history" `
    -Method GET -Headers @{"Authorization"="Bearer $token"}
$locations = $historyResponse.Content | ConvertFrom-Json
$locations | ForEach-Object {
    Write-Host "$_.latitude°, $_.longitude° | $_.timestamp | Accuracy: $_.accuracy m"
}
```

---

## **💾 Verify Data Persistence**

### **Check if Data is Saved**
1. **Upload work photo** (as shown above)
2. **Stop backend server** (Ctrl+C)
3. **Restart backend**: `node backend/sqlite-server.js`
4. **Login again** and view complaint
5. ✅ **Photos still there!** - Data persists

### **Check Database Directly**
```javascript
// Start Node REPL
node

// In REPL:
const sqlite3 = require('sqlite3').verbose();
const db = new sqlite3.Database(':memory:');

// View work images
db.all("SELECT * FROM workImages", (err, rows) => {
    console.log("Work Images:", rows);
});

// View location history
db.all("SELECT * FROM locationHistory", (err, rows) => {
    console.log("Location History:", rows);
});
```

---

## **🎯 Full Feature Test Checklist**

- [ ] **Work Progress - Upload**
  - [ ] Login as electrician
  - [ ] Go to Work Progress tab
  - [ ] Select complaint ID
  - [ ] Upload image file
  - [ ] Add description
  - [ ] Click upload button
  - [ ] Photo appears in gallery

- [ ] **Work Progress - View**
  - [ ] Photos display with images
  - [ ] Timestamps showing
  - [ ] Descriptions visible
  - [ ] Electrician name showing
  - [ ] Can upload 3+ photos

- [ ] **Location Tracking - Start**
  - [ ] Go to Live Location tab
  - [ ] Enter complaint ID
  - [ ] Click "Start Tracking"
  - [ ] Allow location permission
  - [ ] Current coordinates display
  - [ ] Status shows "Tracking: ON"

- [ ] **Location Tracking - Update**
  - [ ] Location updates every 30 seconds
  - [ ] Timestamp updates
  - [ ] Accuracy shows (±Xm)
  - [ ] Multiple locations in history
  - [ ] All with different times

- [ ] **Location Tracking - Stop**
  - [ ] Click "Stop Tracking"
  - [ ] Button changes to "Start Tracking"
  - [ ] Status shows "Tracking: OFF"
  - [ ] Data still visible in history

- [ ] **Data Persistence**
  - [ ] Restart backend server
  - [ ] Login again
  - [ ] Photos still visible
  - [ ] Location history still there
  - [ ] All data preserved

---

## **🎮 Test Data**

### **Pre-Created Test Accounts**
```
Customer:
  Phone: +919876543210
  Name: Test Customer
  Role: customer

Electrician:
  Phone: +919876543254
  Name: Test Electrician
  Role: electrician

Admin:
  Phone: +919876543299
  Name: Test Admin
  Role: admin
```

### **Test Locations**
Use these GPS coordinates for testing:
```
Mumbai, India: 19.0760, 72.8884
Delhi, India: 28.7041, 77.1025
Bangalore, India: 12.9716, 77.5946
Hyderabad, India: 17.3850, 78.4867
Pune, India: 18.5204, 73.8567
```

---

## **📊 New API Endpoints**

### **Work Progress Images**
```
POST /api/complaints/:id/work-image
- Upload a work progress photo
- Requires: complaintId, image file, description
- Returns: imageId, imagePath

GET /api/complaints/:id/work-images
- Get all work photos for a complaint
- Returns: Array of images with timestamps
```

### **Location Tracking**
```
POST /api/location/update
- Save current GPS location
- Requires: latitude, longitude, accuracy, complaintId
- Returns: locationId

GET /api/complaints/:id/live-location
- Get latest electrician location
- Returns: Most recent location data

GET /api/complaints/:id/location-history
- Get location tracking history
- Returns: Array of locations (last 50 points)
```

---

## **🐛 Common Issues**

### **Issue: "Please select a complaint ID and upload an image"**
**Solution:** Make sure both complaint ID field is filled AND image file is selected

### **Issue: Photo won't upload**
**Solution:** 
- Check file is JPEG/PNG/GIF format
- Check file size (usually max 5MB)
- Check backend is running

### **Issue: Location permission denied**
**Solution:**
- Click "Allow" when browser asks for location
- Check browser location settings
- Try different browser if issue persists

### **Issue: Location not updating**
**Solution:**
- Check internet connection
- Verify GPS is enabled (on phone/device)
- Try moving to outdoor area
- Refresh page and try again

### **Issue: Photos/Location disappeared after restart**
**Solution:** 
- Backend uses in-memory database (SQLite)
- Data is restored when backend restarts
- For persistent storage, use MySQL (production mode)

---

## **🎓 Learning Resources**

- **Full Guide**: See [NEW_FEATURES_GUIDE.md](NEW_FEATURES_GUIDE.md)
- **API Reference**: See [API_DOCS.md](API_DOCS.md)
- **Architecture**: See [SYSTEM_ARCHITECTURE.md](SYSTEM_ARCHITECTURE.md)
- **Deployment**: See [PRODUCTION_DEPLOYMENT_GUIDE.md](PRODUCTION_DEPLOYMENT_GUIDE.md)

---

## **✅ Success Indicators**

You'll know the features are working when you see:

✅ **Work Progress Tab**
- File upload works
- Photos appear in gallery
- Descriptions show
- Timestamps update

✅ **Live Location Tab**
- Current coordinates display
- Location updates every 30 seconds
- Location history builds up
- All data saves to database

✅ **Data Persistence**
- Photos visible after server restart
- Location history preserved
- Customer sees all updates in real-time

---

## **🚀 Next Steps**

1. ✅ Test both features in browser (http://localhost:8000)
2. ✅ Upload 3+ work photos
3. ✅ Track location for 2-3 minutes
4. ✅ Restart backend and verify data
5. ✅ Deploy to production (see PRODUCTION_DEPLOYMENT_GUIDE.md)

---

**You're all set! Start using the new features now! 🎉**