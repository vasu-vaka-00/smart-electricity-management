# 👨‍💻 **DEVELOPER QUICK REFERENCE**

## **Project Overview**

**Smart Electrician Management System** - A complete full-stack application for managing electrical service requests, tracking complaints, and assigning work to electricians.

**Stack:** Node.js + Express (Backend) | HTML/CSS/JS (Frontend) | SQLite/MySQL (Database)

---

## **Quick Start (5 minutes)**

### **1. Start Backend**
```bash
cd backend
node sqlite-server.js
# Output: Server running on http://localhost:5000
```

### **2. Start Frontend**
```bash
# In another terminal
cd frontend
npx http-server -p 8000
# Or: python -m http.server 8000
# Visit: http://localhost:8000
```

### **3. Test System**
- Open browser: `http://localhost:8000`
- Register: Any phone number (e.g., +919876543210)
- Login: Same phone number
- Submit a complaint

---

## **Architecture Overview**

```
┌─────────────────────────────────────────────────────┐
│  Browser (index.html + script.js)                   │
│  - Login/Register forms                             │
│  - Complaint dashboard                              │
│  - Role-based views                                 │
└──────────────────┬──────────────────────────────────┘
                   │ HTTP/JSON
                   ▼
┌─────────────────────────────────────────────────────┐
│  Backend API (sqlite-server.js)                     │
│  - Port: 5000                                       │
│  - Routes: /api/auth, /api/complaints, etc.         │
│  - Middleware: JWT auth, error handling             │
└──────────────────┬──────────────────────────────────┘
                   │ Database Queries
                   ▼
┌─────────────────────────────────────────────────────┐
│  Database (SQLite/MySQL)                            │
│  - users: User accounts                             │
│  - complaints: Service requests                     │
│  - notifications: User notifications                │
└─────────────────────────────────────────────────────┘
```

---

## **Key Files & Their Purpose**

| File | Purpose | Type |
|------|---------|------|
| `backend/sqlite-server.js` | Main API server | Node.js |
| `backend/server.js` | MySQL version (commented) | Node.js |
| `frontend/index.html` | UI/Layout | HTML |
| `frontend/script.js` | Frontend logic | JavaScript |
| `.env` | Configuration | Config |
| `database_setup.sql` | Schema | SQL |

---

## **Most Common Tasks**

### **Add a New API Endpoint**

```javascript
// In sqlite-server.js, add route:
app.get('/api/new-feature', authenticate, async (req, res) => {
    try {
        const userId = req.userId;
        // Your logic here
        res.json({ message: "Success", data: result });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});
```

### **Add Frontend Feature**

```javascript
// In script.js
async function newFeature() {
    try {
        const token = localStorage.getItem('token');
        const response = await fetch('http://localhost:5000/api/new-feature', {
            headers: { 'Authorization': `Bearer ${token}` }
        });
        const data = await response.json();
        alert(`Success: ${data.message}`);
    } catch (err) {
        alert(`Error: ${err.message}`);
    }
}
```

### **Test an Endpoint with PowerShell**

```powershell
# Set token
$token = "eyJhbGc..." # Your JWT token

# Make request
$response = Invoke-WebRequest `
    -Uri "http://localhost:5000/api/complaints" `
    -Method GET `
    -Headers @{"Authorization" = "Bearer $token"}

# View response
$response.Content | ConvertFrom-Json
```

### **Query Database Directly**

```javascript
// In sqlite-server.js or Node REPL
const sqlite3 = require('sqlite3').verbose();
const db = new sqlite3.Database(':memory:');

db.all("SELECT * FROM users", (err, rows) => {
    console.log(rows);
});
```

---

## **API Endpoints Reference**

### **Authentication**
```
POST   /api/auth/register        Register user
POST   /api/auth/login           Login user
GET    /api/auth/profile         Get user profile
```

### **Complaints**
```
POST   /api/complaints           Create complaint
GET    /api/complaints           Get all (admin)
GET    /api/complaints/my-complaints  Get user's complaints
PUT    /api/complaints/:id       Update status
DELETE /api/complaints/:id       Delete complaint
GET    /api/complaints/:id       Get single complaint
```

### **Files**
```
POST   /api/complaints/:id/photo Upload photo
```

### **Admin**
```
GET    /api/admin/users          List all users
GET    /api/admin/statistics     System statistics
GET    /api/admin/complaints     All complaints
```

### **Notifications**
```
GET    /api/notifications        Get user notifications
POST   /api/notifications        Create notification
PUT    /api/notifications/:id    Mark as read
```

### **System**
```
GET    /api/health               Health check
```

---

## **Database Schema**

### **Users Table**
```sql
id (INTEGER PRIMARY KEY)
name (VARCHAR)
phone (VARCHAR UNIQUE)
email (VARCHAR)
password (VARCHAR)
role (ENUM: customer, electrician, admin)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)
```

### **Complaints Table**
```sql
id (INTEGER PRIMARY KEY)
customerId (INTEGER)
electricianId (INTEGER - nullable)
title (VARCHAR)
description (TEXT)
issue (VARCHAR)
photos (TEXT - JSON array)
status (ENUM: pending, in_progress, completed, cancelled)
priority (ENUM: low, medium, high)
location (VARCHAR)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)
```

### **Notifications Table**
```sql
id (INTEGER PRIMARY KEY)
userId (INTEGER)
complaintId (INTEGER - nullable)
type (VARCHAR)
message (TEXT)
isRead (BOOLEAN)
created_at (TIMESTAMP)
```

---

## **Environment Variables**

```env
# Server
PORT=5000
NODE_ENV=development

# Database (MySQL)
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=electrician_db

# Authentication
JWT_SECRET=your_secret_key_here_min_32_chars

# Twilio SMS
TWILIO_ACCOUNT_SID=ACxxxxxxxxx
TWILIO_AUTH_TOKEN=yyyyyyyyyyyy
TWILIO_PHONE=+1234567890

# Email (Gmail)
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=app-password
```

---

## **Common Errors & Solutions**

| Error | Cause | Solution |
|-------|-------|----------|
| `EADDRINUSE: address already in use :::5000` | Port occupied | Kill process: `netstat -ano \| findstr :5000` then `taskkill /PID <pid> /F` |
| `Cannot find module 'sqlite3'` | Missing package | Run `npm install` |
| `jwt malformed` | Invalid token | Token expired or wrong format |
| `CORS error` | Frontend from different origin | Check CORS middleware in server |
| `File not found` | Wrong path | Use absolute paths: `/uploads/file.jpg` |

---

## **Testing (Manual/Automated)**

### **Manual API Test**

```bash
# Register
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John","phone":"+919876543210","role":"customer"}'

# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"phone":"+919876543210"}'

# Submit Complaint (with token)
curl -X POST http://localhost:5000/api/complaints \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Need help","description":"...","issue":"...","priority":"high"}'
```

### **Browser Testing**

1. Open http://localhost:8000
2. Register → fills form → click Register
3. Login → enter phone → click Login
4. Dashboard → submit complaint → view complaints
5. Check browser console for errors (F12)
6. Check network tab to inspect API calls

---

## **Debugging Tips**

### **Enable Debug Logging**

```javascript
// In sqlite-server.js
const DEBUG = true;
if (DEBUG) {
    console.log('Request:', req.method, req.path);
    console.log('Body:', req.body);
    console.log('User:', req.userId);
}
```

### **Check Database Contents**

```bash
# SQLite (in Node REPL)
const db = require('better-sqlite3')(':memory:');
console.log(db.prepare('SELECT * FROM users').all());

# MySQL
mysql -u root -p electrician_db
mysql> SELECT * FROM users;
mysql> SELECT COUNT(*) FROM complaints;
```

### **Monitor API Requests**

```javascript
// Middleware to log all requests
app.use((req, res, next) => {
    console.log(`[${new Date().toISOString()}] ${req.method} ${req.path}`);
    console.log('Auth:', req.headers.authorization ? 'Yes' : 'No');
    next();
});
```

### **Check Frontend Errors**

```javascript
// In script.js, wrap all fetch calls
try {
    const response = await fetch(url, options);
    if (!response.ok) {
        console.error('API Error:', response.status, response.statusText);
    }
    const data = await response.json();
    console.log('Success:', data);
} catch (err) {
    console.error('Network Error:', err);
}
```

---

## **Performance Optimization**

### **Database**
- Add indexes on frequently queried columns (phone, customerId)
- Use pagination for large result sets
- Cache frequently accessed data

### **Backend**
- Use compression: `app.use(compression())`
- Implement rate limiting
- Cache API responses

### **Frontend**
- Lazy load images
- Minimize CSS/JS
- Cache API responses in localStorage
- Use debouncing for search

---

## **Security Checklist**

- [x] Validate all user inputs
- [x] Use JWT tokens (expires in 24h)
- [x] Hash passwords (bcrypt)
- [x] Sanitize SQL queries (using parameterized queries)
- [x] CORS enabled for frontend only
- [x] File upload validation (JPEG/PNG only)
- [x] Error messages don't expose internals
- [x] Rate limiting on auth endpoints

---

## **Git Workflow**

```bash
# Create feature branch
git checkout -b feature/new-feature

# Make changes
git add .
git commit -m "feat: add new feature"

# Push and create PR
git push origin feature/new-feature
```

---

## **Deployment Quick Links**

- **Local Testing:** http://localhost:8000
- **API Base:** http://localhost:5000
- **Health Check:** http://localhost:5000/api/health
- **Production:** Follow PRODUCTION_DEPLOYMENT_GUIDE.md

---

## **Useful Commands**

```bash
# Backend
npm install                    # Install dependencies
npm start                      # Start server
npm test                       # Run tests

# Frontend (if using server)
npx http-server -p 8000       # Start on port 8000
npx http-server -p 3000 -c-1  # No cache

# Database
npm exec sqlite3             # SQLite CLI
mysql -u root -p             # MySQL CLI

# System
ps aux | grep node           # List Node processes
lsof -i :5000                # Find process on port 5000
```

---

## **Documentation Files**

- **API_DOCS.md** - Detailed API reference
- **SYSTEM_ARCHITECTURE.md** - System design
- **QUICK_START.md** - 5-minute setup
- **PRODUCTION_DEPLOYMENT_GUIDE.md** - Deploy to production
- **TESTING_COMPLETE_REPORT.md** - Test results
- **TROUBLESHOOTING.md** - Common issues
- **THIS FILE** - Developer reference

---

## **Need Help?**

1. Check relevant documentation file
2. Review error message in console/logs
3. Search GitHub issues
4. Check backend console for error details
5. Check browser DevTools (F12) network tab

---

**Last Updated:** 2024  
**Version:** 1.0  
**Status:** Production Ready ✅