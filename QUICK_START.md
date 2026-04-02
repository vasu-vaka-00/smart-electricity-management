# 🚀 Quick Start Guide

Get your Smart Electrician Management System running in 5 minutes!

## Step 1: Install Dependencies
```bash
npm install
```

## Step 2: Setup Database

### Using MySQL Command Line:
```bash
mysql -u root -p
```

Then paste this:
```sql
CREATE DATABASE electrician_db;
USE electrician_db;

-- Copy the SQL from database_setup.sql and run it
```

Or use the SQL file directly:
```bash
mysql -u root -p < database_setup.sql
```

## Step 3: Configure .env
```bash
# Edit .env with your credentials
# Key changes needed:
DB_PASSWORD=your_mysql_password
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password
TWILIO_ACCOUNT_SID=your_sid
TWILIO_AUTH_TOKEN=your_token
TWILIO_PHONE=+1234567890
```

## Step 4: Run Backend
```bash
npm run dev
# Server will start at http://localhost:5000
```

## Step 5: Open Frontend
```bash
# Option 1: Direct in browser
Open: frontend/index.html

# Option 2: Use Live Server (VS Code)
Right-click index.html → Open with Live Server

# Option 3: Python server
cd frontend
python -m http.server 8000
# Open: http://localhost:8000
```

## ✅ You're Ready!

### Test Login Credentials:

**Customer:**
- Email: customer@test.com
- Password: password123

**Electrician:**
- Email: electrician@test.com
- Password: password123

**Admin:**
- Email: admin@electrician.com
- Password: admin123

---

## 🔧 Optional Setup

### Create Test Accounts (SQL)
```sql
USE electrician_db;

-- Create test customer
INSERT INTO users (email, password, name, phone, role, state, district, region, isVerified) 
VALUES ('customer@test.com', '$2a$10$...hashed_password...', 'Test Customer', '+919876543210', 'customer', 'Maharashtra', 'Mumbai', 'Andheri', true);

-- Create test electrician
INSERT INTO users (email, password, name, phone, role, state, district, region, isVerified) 
VALUES ('electrician@test.com', '$2a$10$...hashed_password...', 'Test Electrician', '+919876543211', 'electrician', 'Maharashtra', 'Mumbai', 'Dadar', true);
```

### Enable Gmail Less Secure Apps
1. Go to [myaccount.google.com](https://myaccount.google.com)
2. Security → Less secure app access → Enable

### Get Twilio Free Trial
1. Sign up at [twilio.com](https://twilio.com)
2. Get $15 free credit
3. Add test phone numbers

---

## 🎯 First Steps in App

1. **Register** as Customer
2. **Login** with email + OTP
3. **Create Complaint** with photo
4. **Track Status** in My Complaints
5. Switch to **Electrician** role to see assigned complaints

---

## 📞 Need Help?

- Check logs in terminal
- Verify database connection
- Ensure all ports are available
- Check .env configuration
- Review error messages in browser console

**Happy Testing!** ⚡