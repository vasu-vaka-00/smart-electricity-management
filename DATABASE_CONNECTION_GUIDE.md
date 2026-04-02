# 🔗 Database Connection & Verification Guide

Complete step-by-step guide to connect, verify, and test your database with the backend.

---

## ✅ Quick Start (3 Steps)

### Step 1: Run Database Test
```bash
npm run test-db
```

Should see: ✅ ALL TESTS PASSED - Database Ready!

### Step 2: Start Backend
```bash
npm run dev
```

Should see server startup message with endpoints

### Step 3: Test API Connection
Open in browser:
```
http://localhost:5000/api/health
```

Should return:
```json
{
  "status": "healthy",
  "database": "connected",
  "timestamp": "2024-03-18T10:30:00.000Z",
  "uptime": 123.456
}
```

---

## 📋 Full Verification Steps

### **STEP 1: Verify MySQL is Running**

**Windows:**
```bash
# Check if MySQL service is running
Get-Service MySQL*

# If not running, start it:
net start MySQL80
```

**Mac:**
```bash
# Check status
brew services list | grep mysql

# Start if needed
brew services start mysql
```

**Linux:**
```bash
# Check status
sudo systemctl status mysql

# Start if needed
sudo systemctl start mysql
```

---

### **STEP 2: Check Database Exists**

```bash
# Login to MySQL
mysql -u root -p

# If prompted for password, just press Enter
# (default is no password or "root")
```

Then run:
```sql
-- Show all databases
SHOW DATABASES;

-- You should see: electrician_db
-- If not, run:
mysql -u root -p < database_setup.sql
```

---

### **STEP 3: Test Database Tables**

```sql
-- Connect to database
USE electrician_db;

-- Show all tables
SHOW TABLES;

-- Should show 3 tables:
-- - users
-- - complaints
-- - notifications

-- Count records in each
SELECT COUNT(*) as user_count FROM users;
SELECT COUNT(*) as complaint_count FROM complaints;
SELECT COUNT(*) as notification_count FROM notifications;
```

---

### **STEP 4: Run Connection Test Script**

```bash
npm run test-db
```

**Expected Output:**
```
🔍 Testing Database Connection...

📋 Connection Config:
  Host: localhost
  User: root
  Database: electrician_db
  Password: ✅ Custom

⏳ Attempting connection...
✅ Connection successful!

⏳ Checking database...
✅ Database "electrician_db" exists

⏳ Checking tables...
✅ Found 3 tables:
   📊 users
   📊 complaints
   📊 notifications

...
═══════════════════════════════════════════
✅ ALL TESTS PASSED - Database Ready!
═══════════════════════════════════════════
```

---

### **STEP 5: Start Backend Server**

```bash
npm run dev
```

**Expected Output:**
```
═══════════════════════════════════════════════════════
🚀 Smart Electrician Management System - Backend
═══════════════════════════════════════════════════════

📋 Configuration:
  Database: electrician_db
  Host: localhost
  User: root
  Port: 5000
  Environment: development

📦 Initializing Database...
✅ Connected to MySQL successfully
  Creating users table...
  ✅ Users table ready
  Creating complaints table...
  ✅ Complaints table ready
  Creating notifications table...
  ✅ Notifications table ready

✅ Database initialized successfully (3 tables)

═══════════════════════════════════════════════════════
✅ SERVER READY
═══════════════════════════════════════════════════════

🌐 API Base URL: http://localhost:5000/api
💚 Health Check: http://localhost:5000/api/health
📁 Uploads: http://localhost:5000/uploads

🎯 Available Endpoints:
...
```

---

### **STEP 6: Test Health Check Endpoint**

Open browser or use curl:

**Browser:**
```
http://localhost:5000/api/health
```

**Curl:**
```bash
curl http://localhost:5000/api/health
```

**Expected Response:**
```json
{
  "status": "healthy",
  "database": "connected",
  "timestamp": "2024-03-18T10:30:45.123Z",
  "uptime": 45.678
}
```

---

## 🧪 Test API Endpoints with Postman

### **Create Test Account**

1. **Open Postman**
2. **Create new request**
   - Method: `POST`
   - URL: `http://localhost:5000/api/auth/register`
   - Body (JSON):
   ```json
   {
     "email": "test@example.com",
     "password": "password123",
     "name": "Test User",
     "phone": "+919876543210",
     "role": "customer",
     "state": "Maharashtra",
     "district": "Mumbai",
     "region": "Andheri"
   }
   ```

3. **Click Send**
   - Should get: `{"message": "User registered successfully"}`

### **Verify in Database**

```sql
USE electrician_db;
SELECT * FROM users WHERE email = 'test@example.com';
```

Should show your test user!

---

## ❌ Troubleshooting

### **Cannot Connect to MySQL**

```
Error: connect ECONNREFUSED 127.0.0.1:3306
```

**Fix:**
```bash
# Start MySQL service
net start MySQL80              # Windows
brew services start mysql      # Mac
sudo systemctl start mysql     # Linux

# Verify it's running
mysql -u root -p -e "SELECT 1;"
```

---

### **Database Not Found**

```
Error: Unknown database 'electrician_db'
```

**Fix:**
```bash
# Recreate database
mysql -u root -p < database_setup.sql

# Verify
mysql -u root -p
> SHOW DATABASES;
> USE electrician_db;
> SHOW TABLES;
```

---

### **Tables Not Created**

```
Error: Table 'electrician_db.users' doesn't exist
```

**Fix:**
```bash
# Re-run setup
mysql -u root -p < database_setup.sql

# Or manually in MySQL:
USE electrician_db;
SHOW TABLES;  # Should show 3 tables
```

---

### **Wrong Password**

```
Error: Client does not support authentication protocol
```

**Fix:**
1. Edit `.env`:
```env
DB_PASSWORD=root
# or your actual MySQL password
```

2. Test connection:
```bash
mysql -u root -p
# Enter password when prompted
```

---

### **Port Already in Use**

```
Error: listen EADDRINUSE :::5000
```

**Fix:**
1. Kill process on port 5000:
```bash
# Windows
Get-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess | Stop-Process -Force

# Mac/Linux
lsof -ti:5000 | xargs kill -9
```

2. Or change port in `.env`:
```env
PORT=5001
```

---

## 🔄 Connection Flow

```
Client (Browser)
    ↓
Frontend (index.html)
    ↓
API Request (JavaScript)
    ↓
Backend Server (server.js)
    ↓
MySQL Connection Pool
    ↓
Database (electrician_db)
    ↓
Return Data
```

---

## 📊 Database Structure

### **Users Table**
- id, email, password
- name, phone, role
- state, district, region
- otp, otpExpiry, isVerified
- createdAt

### **Complaints Table**
- id, customerId, electricianId
- title, description, issue
- beforePhoto, afterPhoto
- status, priority
- state, district, region, latitude, longitude
- rating, review
- raiseDate, assignedDate, completedDate, closeDate

### **Notifications Table**
- id, userId, complaintId
- type, message, isRead, createdAt

---

## ✅ Verification Checklist

- [ ] MySQL is installed and running
- [ ] Database `electrician_db` exists
- [ ] 3 tables created (users, complaints, notifications)
- [ ] .env file configured correctly
- [ ] npm run test-db passes all tests
- [ ] npm run dev starts without errors
- [ ] http://localhost:5000/api/health returns healthy status
- [ ] Can register user via POST /api/auth/register
- [ ] User data appears in database

---

## 🎉 All Connected!

If you've completed all steps and everything shows ✅, your database is fully connected and working!

**Next:** 
- Test frontend at `frontend/index.html`
- Register and login with OTP
- Submit a complaint with photo
- Track the workflow

---

**Questions?** Check **TROUBLESHOOTING.md** for more help!