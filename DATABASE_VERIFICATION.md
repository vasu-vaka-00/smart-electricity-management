# 🎯 Database Connection - Quick Checklist

Complete these steps in order to connect and verify your database.

---

## ✅ STEP 1: Update .env File (If Needed)

Check your `.env` file:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=root         ← Change if you have a password
DB_NAME=electrician_db
PORT=5000
```

**Common passwords to try:**
- `root` (default for most)
- `` (empty password)
- `your_password`
- Match what you set during MySQL installation

---

## ✅ STEP 2: Run Database Test (1 minute)

```bash
npm run test-db
```

**You should see:**
```
✅ Connection successful!
✅ Database "electrician_db" exists
✅ Found 3 tables
✅ ALL TESTS PASSED - Database Ready!
```

**If test fails:** See DATABASE_CONNECTION_GUIDE.md Troubleshooting

---

## ✅ STEP 3: Start Backend Server (1 minute)

```bash
npm run dev
```

**You should see:**
```
✅ Connected to MySQL successfully
✅ Database initialized successfully (3 tables)
✅ SERVER READY
🌐 API Base URL: http://localhost:5000/api
💚 Health Check: http://localhost:5000/api/health
```

If you see all ✅, move to next step.

---

## ✅ STEP 4: Test Health Endpoint (30 seconds)

Open in browser or new terminal:
```
http://localhost:5000/api/health
```

**You should see:**
```json
{
  "status": "healthy",
  "database": "connected",
  "timestamp": "...",
  "uptime": 123.456
}
```

---

## ✅ STEP 5: Test API with Frontend

Open in browser:
```
frontend/index.html
```

**Try these actions:**
1. Click "Register"
2. Fill in test user details
3. Click "Create Account"
4. See success message ✅
5. Check database: 

```bash
# In another terminal, verify user was created:
mysql -u root -p electrician_db -e "SELECT * FROM users;"
```

---

## 📊 Summary

| Step | Command | Expected Result |
|------|---------|-----------------|
| 1 | Check .env | DB_PASSWORD set |
| 2 | `npm run test-db` | All tests pass ✅ |
| 3 | `npm run dev` | Server starts ✅ |
| 4 | `http://localhost:5000/api/health` | Returns healthy ✅ |
| 5 | Frontend registration | User appears in DB ✅ |

---

## 🆘 Quick Fixes

**MySQL not running?**
```bash
net start MySQL80              # Windows
brew services start mysql      # Mac  
sudo systemctl start mysql     # Linux
```

**Wrong password?**
Edit `.env` and try:
```env
DB_PASSWORD=root
```

**Database doesn't exist?**
```bash
mysql -u root -p < database_setup.sql
```

**Port 5000 already in use?**
Edit `.env`:
```env
PORT=5001
```

---

## ✨ Status Check

Once everything is working:

```
✅ Database connected
✅ Tables created
✅ Backend running
✅ API responding
✅ Frontend accessible
```

**You're ready to use the system!**

---

**Next:** Open `frontend/index.html` and start using the system!

For detailed help, see: `DATABASE_CONNECTION_GUIDE.md`