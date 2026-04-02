# Smart Electrician Management System
## Complete Setup Guide

A comprehensive web application for managing electrical complaints with role-based access for customers, electricians, and administrators.

---

## 📋 Features

✅ **User Authentication**
- Login with phone number (no OTP)
- Admin registration restricted to one fixed admin number
- Email and SMS notifications
- Role-based access (Customer, Electrician, Admin)

✅ **Complaint Management**
- Submit complaints with before/after photos
- Real image upload using multer
- Location tagging (state, district, region)
- GPS coordinates support
- Status tracking (Pending → Assigned → In Progress → Completed → Closed)

✅ **Electrician Dashboard**
- View assigned complaints
- Upload after-completion photos
- Mark jobs as complete


✅ **Customer Dashboard**
- Submit and track complaints
- View complaint status in real-time
- Upload before photos
- Receive notifications

✅ **Admin Dashboard**
- Manage all complaints
- Assign electricians to jobs
- Delete/manage records
- User management

✅ **Notifications**
- Email notifications via Gmail SMTP
- SMS notifications via Twilio
- In-app notification system
- Real-time updates

✅ **Responsive Design**
- Mobile-friendly interface
- Works on all devices
- Clean and intuitive UI

---

## 🛠️ Technical Stack

**Backend:**
- Node.js + Express.js
- MySQL/MariaDB Database
- JWT Authentication
- Bcryptjs for password hashing
- Multer for file uploads
- Nodemailer for emails
- Twilio for SMS

**Frontend:**
- HTML5
- CSS3 (Responsive)
- Vanilla JavaScript (ES6+)
- REST API Integration

---

## 📦 Installation Steps

### 1. **Prerequisites**
Make sure you have installed:
- Node.js (v14 or higher)
- MySQL/MariaDB
- Git

### 2. **Clone/Setup Project**
```bash
cd electrician_project
npm install
```

### 3. **Database Setup**

**Step A: Create Database (MySQL)**
```bash
mysql -u root -p < database_setup.sql
```

**Step B: Or manually in MySQL CLI:**
```sql
CREATE DATABASE electrician_db;
USE electrician_db;
-- (Copy contents from database_setup.sql file)
```

### 4. **Configure Environment Variables**

Edit `.env` file with your credentials:

```env
# Database
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=electrician_db

# JWT Secret
JWT_SECRET=your_super_secret_key_here
ADMIN_PHONE=9059480911

# Email (Gmail)
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password

# SMS (Twilio)
TWILIO_ACCOUNT_SID=your_account_sid
TWILIO_AUTH_TOKEN=your_auth_token
TWILIO_PHONE=+1234567890

# Server
PORT=5000
```

#### **How to Get Gmail App Password:**
1. Go to [myaccount.google.com](https://myaccount.google.com)
2. Enable 2-Factor Authentication
3. Go to Security → App passwords
4. Select Mail and Windows Computer
5. Generate password and copy it

#### **How to Get Twilio Credentials:**
1. Sign up at [twilio.com](https://twilio.com)
2. Get your Account SID and Auth Token
3. Get a Twilio phone number
4. Add test numbers in console

### 5. **Update Database Connection (if needed)**

File: `backend/server.js` (Line ~22)
```javascript
const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});
```

### 6. **Start Backend Server**

```bash
# Terminal 1 - Backend
npm start
# Or with nodemon (auto-reload)
npm run dev
```

Server will run on: `http://localhost:5000`

### 7. **Open Frontend**

Option A: Open `frontend/index.html` directly in browser
Option B: Use Live Server extension in VS Code
Option C: Use Python's built-in server:
```bash
# Terminal 2 - Frontend
cd frontend
python -m http.server 8000
# Open http://localhost:8000
```

---

## 🔐 Default Test Accounts

### Admin Account
```
Phone: 9059480911
Rule: only this number can register as admin
```

### Customer Account
```
Register with any unique phone number
Role: customer
```

### Electrician Account
```
Register with any unique phone number
Role: electrician
```

**Note:** Login is now phone-number based (no OTP step in UI flow).

---

## 📁 Project Structure

```
electrician_project/
├── backend/
│   └── server.js/
│       └── server.js (Main server file)
├── frontend/
│   ├── index.html (Main UI)
│   └── script.js (Frontend logic)
├── uploads/ (Auto-created for images)
├── .env (Configuration file)
├── package.json (Dependencies)
├── database_setup.sql (Database schema)
└── README.md (This file)
```

---

## 🚀 API Endpoints

### **Authentication**
```
POST   /api/auth/register      - Register new user
POST   /api/auth/login         - Login with phone number and get token
```

### **Complaints**
```
POST   /api/complaints         - Create new complaint
GET    /api/complaints         - Get all complaints (admin only)
GET    /api/complaints/my-complaints - Get user's complaints
PUT    /api/complaints/:id     - Update complaint (add photo, change status)
DELETE /api/complaints/:id     - Delete complaint (admin only)
PUT    /api/complaints/:id/assign - Assign electrician (admin only)
```

### **Statistics**
```
GET    /api/stats              - Get user statistics
```

### **Notifications**
```
GET    /api/notifications      - Get user notifications
PUT    /api/notifications/:id/read - Mark as read
```

### **Users**
```
GET    /api/users/:id          - Get user profile
```

---

## 🔄 Workflow Example

### Customer Filing a Complaint:
1. Register as Customer
2. Login with phone number
3. Go to "New Complaint"
4. Enter complaint details (issue, location, etc.)
5. Upload "Before" photo
6. Submit complaint
7. Receives email notification
8. Can track status in "My Complaints"
9. Rate electrician after completion

### Electrician Completing Job:
1. Register as Electrician
2. Login with credentials
3. View assigned complaints
4. Mark as "In Progress"
5. Upload "After" photo
6. Mark as "Completed"

### Admin Managing System:
1. Login as Admin
2. View all complaints
3. Can delete/manage records
4. Assign electricians to jobs
5. View system statistics

---

## 🐛 Troubleshooting

### **Port 5000 Already in Use**
```bash
# Windows (PowerShell)
Get-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess
Stop-Process -Id <PID> -Force

# Linux/Mac
lsof -ti:5000 | xargs kill -9
```

### **Database Connection Error**
1. Verify MySQL is running
2. Check credentials in `.env`
3. Ensure database `electrician_db` exists
4. Run database_setup.sql

### **Email/SMS Not Sending**
1. Check `.env` credentials
2. Enable "Less secure apps" for Gmail (if needed)
3. Verify Twilio account has credits
4. Check test phone numbers in Twilio console

### **CORS Error**
Ensure CORS is enabled in server.js (line ~14)

### **Image Upload Not Working**
1. Check `/uploads` folder exists
2. Verify multer configuration
3. Check file permissions
4. Ensure image format is jpg/png

---

## 📊 Database Schema

### Users Table
- id, email, password, name, phone, role
- state, district, region, latitude, longitude
- isVerified, createdAt

### Complaints Table
- id, customerId, electricianId, title, description, issue
- beforePhoto, afterPhoto, status, priority
- state, district, region, latitude, longitude
- rating, review, raiseDate, closeDate

### Notifications Table
- id, userId, complaintId, type, message, isRead, createdAt

### WorkImages Table
- id, complaintId, electricianId, imagePath, description
- timestamp, latitude, longitude

### LocationHistory Table
- id, electricianId, complaintId
- latitude, longitude, accuracy, timestamp

---

## 🔐 Security Features

✅ Password Hashing with Bcryptjs
✅ JWT Token Authentication
✅ Phone-number based login
✅ Single fixed admin number enforcement
✅ Input Validation
✅ SQL Injection Prevention (Parameterized Queries)
✅ CORS Protection
✅ Role-Based Access Control

---

## 📱 Mobile Responsiveness

The system is fully responsive with breakpoints:
- Desktop: 1200px+
- Tablet: 768px - 1199px
- Mobile: <768px

---

## 🚢 Deployment (Production)

### **Backend Deployment (Heroku)**
```bash
# Install Heroku CLI
heroku login
heroku create your-app-name
git push heroku main
```

### **Frontend Deployment (Netlify/Vercel)**
```bash
# Build and deploy frontend folder
# Configure API_BASE to production server
```

### **Environment Variables in Production**
Use secure environment variable management:
- Heroku Config Vars
- AWS Secrets Manager
- Google Cloud Secrets

---

## 📚 Additional Resources

- [Express.js Docs](https://expressjs.com/)
- [MySQL Docs](https://dev.mysql.com/doc/)
- [JWT Auth](https://jwt.io/)
- [Multer Upload](https://github.com/expressjs/multer)
- [Twilio SMS](https://www.twilio.com/docs)
- [Nodemailer](https://nodemailer.com/)

---

## 👥 Support

For issues or questions:
1. Check troubleshooting section
2. Review console errors
3. Check database connection
4. Verify API endpoints

---

## 📄 License

This project is open source and available for educational purposes.

---

## 🎉 You're All Set!

Your Smart Electrician Management System is ready to use! 
Start the backend, open the frontend, and begin managing complaints efficiently.

**Happy Coding!** ⚡