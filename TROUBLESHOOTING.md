# 🆘 Troubleshooting & FAQ

Complete troubleshooting guide for Smart Electrician System

---

## ❌ Common Issues & Solutions

### 🔴 Server & Database Issues

#### **Server Won't Start**
```
Error: listen EADDRINUSE :::5000
```
**Solution:**
```bash
# Windows - Kill process using port 5000
Get-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess | Stop-Process -Force

# Linux/Mac
lsof -ti:5000 | xargs kill -9

# Or change port in .env
PORT=5001
```

#### **Cannot Connect to MySQL**
```
Error: connect ECONNREFUSED 127.0.0.1:3306
```
**Solution:**
1. Check MySQL is running
```bash
# Windows
net start MySQL80

# Mac
brew services start mysql

# Linux
sudo service mysql start
```

2. Verify credentials in .env
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_actual_password
DB_NAME=electrician_db
```

3. Test connection
```bash
mysql -u root -p -e "use electrician_db; show tables;"
```

#### **Database Tables Not Found**
**Solution:**
```bash
# Re-run setup
mysql -u root -p < database_setup.sql

# Or manually create
mysql -u root -p
USE electrician_db;
SHOW TABLES;  # Should show 3 tables
```

---

### 📧 Email & Notification Issues

#### **Emails Not Sending**
```
Error: Invalid login: 535-5.7.8 Username and password not accepted
```
**Solution:**
1. Use **App Password**, not regular Gmail password
   - Go to [myaccount.google.com](https://myaccount.google.com)
   - Security → App passwords
   - Select Mail and Windows Computer
   - Generate new password
   - Use this 16-character password in .env

2. Verify 2FA is enabled
3. Check EMAIL_USER and EMAIL_PASS in .env

#### **Emails Going to Spam**
**Solution:**
- Add email to contacts
- Mark as "Not Spam"
- Check spam folder for links

#### **Nodemailer Connection Timeout**
```
Error: connect ETIMEDOUT
```
**Solution:**
1. Check firewall isn't blocking SMTP port 587
2. Try different transporter settings
```javascript
const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: { user: '...', pass: '...' },
  secure: true,  // Use TLS
  port: 465      // Try 465 instead of 587
});
```

---

### 📱 SMS & Twilio Issues

#### **SMS Not Sending**
```
Error: [21211] Not authenticated
```
**Solution:**
1. Verify Twilio credentials in .env
```env
TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxx  # Should start with AC
TWILIO_AUTH_TOKEN=xxxxxxxxxxxxxxxx  # 32 characters
TWILIO_PHONE=+1234567890  # With country code
```

2. Check your Twilio account has credits
   - Go to [console.twilio.com](https://console.twilio.com)
   - Check account balance

3. Verify test phone number is added
   - In Console → Phone Numbers → Verified Caller IDs
   - Add your personal number

#### **"Invalid Recipient" Error**
```
Error: [21211] Invalid To address
```
**Solution:**
- Phone number must be verified in Twilio
- Use format: +91 for India, +1 for USA, etc.
- Remove spaces: +919876543210 (not +91 9876543210)

---

### 🔐 Authentication Issues

#### **OTP Not Being Generated/Received**
**Solution:**
1. Check email/SMS sending first
2. Verify email address is correct
3. Check OTP expiration (10 minutes)
4. Try again if OTP expired

#### **JWT Token Errors**
```
Error: Invalid token / jwt malformed
```
**Solution:**
1. Ensure token is in Authorization header with "Bearer "
```javascript
fetch(url, {
  headers: { 'Authorization': 'Bearer ' + token }
})
```

2. Token format should be: `Bearer eyJhbGci...`
3. Check token hasn't expired (24 hours)
4. Regenerate if needed by logging in again

#### **"No Token Provided" Error**
**Solution:**
1. Login first to get token
2. Copy token from localStorage
3. Pass in Authorization header

---

### 📸 Image Upload Issues

#### **Images Not Uploading**
```
Error: ENOENT: no such file or directory, open '/uploads'
```
**Solution:**
```bash
# Create uploads folder
mkdir uploads

# On Windows PowerShell
New-Item -ItemType Directory -Path "uploads" -Force

# Restart server
npm run dev
```

#### **File Size Too Large**
**Solution:**
- Increase multer size limit in server.js
```javascript
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ limit: '10mb', extended: true }));
```

#### **Wrong File Type Error**
**Solution:**
- Only JPEG, PNG, GIF accepted
- Compression tool: TinyPNG or similar
- Check file extension before uploading

---

### 🌐 Frontend Issues

#### **Frontend Not Loading**
**Solution:**
1. Open file directly:
```
file:///C:/Users/vasuv/OneDrive/Documents/electrician_project/frontend/index.html
```

2. Or use Live Server
   - Right-click index.html
   - "Open with Live Server"

3. Or Python server:
```bash
cd frontend
python -m http.server 8000
# Open http://localhost:8000
```

#### **"Fail to fetch" Error in Console**
**Solution:**
1. Ensure backend is running (npm run dev)
2. Check API_BASE in script.js
```javascript
const API_BASE = 'http://localhost:5000/api';
```

3. CORS is enabled in server.js (Line 14)

#### **API Requests Returning 404**
**Solution:**
1. Check backend is running on port 5000
2. Verify endpoint path is correct
3. Check request method (POST, GET, etc.)

#### **Forms Not Submitting**
**Solution:**
1. Check browser console (F12) for errors
2. Verify all required fields are filled
3. Check file is selected for image upload
4. Look for validation messages

---

### 🎨 UI/UX Issues

#### **Styling Not Applied**
**Solution:**
- CSS is inline in index.html
- Check browser cache (Ctrl+Shift+Delete)
- Hard refresh: Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac)

#### **Mobile Not Responsive**
**Solution:**
- Check viewport meta tag in index.html
```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```
- Mobile breakpoints at max-width: 768px

#### **Buttons Not Clickable**
**Solution:**
1. Check browser console for JavaScript errors
2. Verify onclick handlers exist in script.js
3. Ensure token is valid before making requests

---

## ❓ FAQ (Frequently Asked Questions)

### Q: How do I reset the database?
**A:** Delete and recreate:
```bash
mysql -u root -p -e "DROP DATABASE electrician_db; CREATE DATABASE electrician_db;"
mysql -u root -p < database_setup.sql
```

### Q: Can I change the port?
**A:** Yes, in .env:
```env
PORT=8080
```

### Q: How do I add new fields to complaints?
**A:** 
1. Modify database_setup.sql
2. Update server.js SQL queries
3. Update frontend HTML form
4. Update script.js to handle new field

### Q: How do I prevent image uploads?
**A:** Remove multer configuration and use URL instead of files

### Q: Can I use PostgreSQL instead of MySQL?
**A:** Yes, change:
```bash
npm install pg
# Update connection in server.js
```

### Q: How do I deploy to production?
**A:** Use Heroku:
```bash
heroku create app-name
heroku config:set JWT_SECRET=...
git push heroku main
# Update frontend API_BASE to Heroku URL
```

### Q: Is it secure for production?
**A:** With these improvements:
```javascript
// Add rate limiting
const rateLimit = require('express-rate-limit');
app.use(rateLimit({ windowMs: 15 * 60 * 1000, max: 100 }));

// Add helmet for security headers
const helmet = require('helmet');
app.use(helmet());

// Enable HTTPS on production
const https = require('https');
```

### Q: How do I backup data?
**A:**
```bash
# Backup database
mysqldump -u root -p electrician_db > backup.sql

# Restore from backup
mysql -u root -p electrician_db < backup.sql
```

### Q: How do I add a new admin user?
**A:**
```sql
INSERT INTO users (email, password, name, phone, role, isVerified) 
VALUES ('admin@email.com', 'hash_password', 'Admin Name', '+919876543210', 'admin', true);
```

### Q: Can multiple users login simultaneously?
**A:** Yes! JWT tokens are independent for each user

### Q: Why is OTP 10 minutes?
**A:** Configurable in server.js line 215:
```javascript
const otpExpiry = new Date(Date.now() + 10 * 60000); // Change 10 to your value
```

### Q: How do I send HTML emails?
**A:** Change in server.js:
```javascript
await transporter.sendMail({
  from: '...',
  to: '...',
  subject: '...',
  html: '<h1>Welcome!</h1>' // Instead of text
});
```

---

## 🔍 Debugging Tips

### 1. **Enable Debug Logging**
```javascript
// In server.js
console.log('Request received:', req.method, req.path);
console.log('User ID:', req.userId);
console.log('Query result:', data);
```

### 2. **Check Network Tab**
- Open browser DevTools (F12)
- Network tab
- Watch API requests
- Check response status and body

### 3. **Use Postman**
- Download [Postman](https://postman.com)
- Import API requests
- Test each endpoint
- Check responses

### 4. **Database Verification**
```bash
mysql -u root -p
USE electrician_db;
SELECT * FROM users;
SELECT * FROM complaints;
```

### 5. **Email Testing**
```javascript
// In server.js, add test endpoint
app.get('/test-email', async (req, res) => {
  try {
    await sendEmail('test@email.com', 'Test', 'Test message');
    res.json({ success: true });
  } catch (err) {
    res.json({ error: err.message });
  }
});
```

---

## 📋 Checklist for Troubleshooting

When something doesn't work:
- [ ] Check server is running (npm run dev)
- [ ] Check MySQL is running
- [ ] Check .env has correct credentials
- [ ] Check browser console for errors (F12)
- [ ] Check server terminal for errors
- [ ] Verify database connection
- [ ] Test email/SMS directly
- [ ] Clear browser cache (Ctrl+Shift+Delete)
- [ ] Check ports are available
- [ ] Try in different browser
- [ ] Restart server and browser

---

## 🚨 Critical Errors & Fixes

| Error | Fix |
|-------|-----|
| EADDRINUSE | Kill process on port or change PORT |
| ECONNREFUSED | Start MySQL server |
| No such file | Create uploads folder |
| Invalid credentials | Check .env values |
| JWT malformed | Use "Bearer " prefix |
| CORS error | Check CORS enabled in server |
| 404 Not found | Check endpoint path |
| 500 Server error | Check server logs |
| Timeout | Check firewall settings |

---

## 📞 When All Else Fails

1. **Check logs** - Terminal and console logs
2. **Google the error** - Copy exact error message
3. **Read documentation** - SETUP_GUIDE.md, API_DOCS.md
4. **Reset and restart**:
   ```bash
   # Fresh start
   npm install
   npm run dev
   ```
5. **Check permissions** - File and folder access
6. **Restart your computer** - Sometimes helps
7. **Ask AI** - Claude, ChatGPT with error logs

---

## 🎯 Performance Optimization

**If system is slow:**
```javascript
// Add caching
const NodeCache = require('node-cache');
const myCache = new NodeCache({ stdTTL: 600 });

// Add pagination
GET /api/complaints?page=1&limit=10

// Add database indexes (already done in setup)

// Compress responses
app.use(compression());

// Connection pooling (already configured)
```

---

**Still need help?**
1. Read the relevant documentation file
2. Check code comments for explanations
3. Review this FAQ for similar issues
4. Verify all setup steps again

Good luck! ⚡