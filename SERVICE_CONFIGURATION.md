# 📧 Service Configuration Guide

Complete setup instructions for Email, SMS, and other external services

---

## 📧 Email Configuration (Nodemailer + Gmail)

### Step 1: Enable 2-Factor Authentication on Gmail
1. Go to [myaccount.google.com](https://myaccount.google.com)
2. Click on "Security" in the left menu
3. Scroll down to "2-Step Verification"
4. Click "2-Step Verification"
5. Follow the setup wizard (you'll need your phone)

### Step 2: Generate App Password
1. After 2FA is enabled, go back to Security
2. Scroll down to "App passwords" (only appears if 2FA is on)
3. Select "Mail" and "Windows Computer" (or your device)
4. Click "Generate"
5. You'll see a 16-character password - **copy this**

### Step 3: Update .env
```env
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=abcd efgh ijkl mnop
```

### Step 4: Test Email
```javascript
// In server.js, test with:
const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: 'your-email@gmail.com',
    pass: 'your-app-password'
  }
});

transporter.sendMail({
  from: 'your-email@gmail.com',
  to: 'recipient@gmail.com',
  subject: 'Test Email',
  text: 'This is a test'
}, (error, info) => {
  if (error) console.log(error);
  else console.log('Email sent:', info.response);
});
```

### Troubleshooting Gmail
- ❌ "Username and password not accepted" → Check app password (not regular password)
- ❌ "Less secure app access denied" → Enable 2FA, then generate app password
- ❌ "Connection timeout" → Check firewall/antivirus blocking SMTP port 587
- ✅ "Email sent successfully" → Configuration complete!

---

## 📱 SMS Configuration (Twilio)

### Step 1: Create Twilio Account
1. Go to [twilio.com](https://www.twilio.com)
2. Click "Sign Up"
3. Enter your details (you'll get $15 free credit)
4. Verify your email and phone number
5. Answer the "What will you build?" questions

### Step 2: Get API Credentials
1. Go to [Twilio Console](https://console.twilio.com)
2. You'll see "Account SID" and "Auth Token" - **copy both**
3. Keep these secret - use .env file

### Step 3: Get a Twilio Phone Number
1. In Twilio Console, go to "Phone Numbers"
2. Click "Buy a number"
3. Choose your country and click "Search"
4. Select a number and click "Buy"
5. Copy the number (format: +1234567890)

### Step 4: Add Test Phone Numbers
1. Go to "Verified Caller IDs" 
2. Add your personal phone number
3. Verify via SMS OTP

### Step 5: Update .env
```env
TWILIO_ACCOUNT_SID=ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
TWILIO_AUTH_TOKEN=your_auth_token_here
TWILIO_PHONE=+1234567890
```

### Step 6: Test SMS
```javascript
const twilio = require('twilio');
const client = twilio('SID', 'TOKEN');

client.messages.create({
  body: 'Test message from Twilio',
  from: '+1234567890',
  to: '+91987XXXXXXXX'
}).then(message => console.log('SMS sent:', message.sid));
```

### Troubleshooting Twilio
- ❌ "Invalid credentials" → Check SID and Auth Token in console
- ❌ "Invalid receiver number" → Must be verified in test mode
- ❌ "Phone not in service" → No free SMS to unverified numbers in trial
- ✅ "SMS sent" → Configuration complete!

---

## 🔑 JWT Secret Configuration

### Step 1: Generate Strong Secret
```bash
# Unix/Linux/Mac
openssl rand -base64 32

# Windows PowerShell
[Convert]::ToBase64String((1..32 | ForEach-Object {0..255 | Get-Random}))

# Or use Node.js
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### Step 2: Update .env
```env
JWT_SECRET=your_randomly_generated_secret_here
```

### Security Tips
- ✅ Use a long random string (32+ characters)
- ✅ Never commit to GitHub
- ✅ Use different secrets for dev/prod
- ✅ Rotate regularly in production
- ❌ Don't use simple passwords

---

## 🗄️ Database Configuration

### MySQL User Setup (Recommended)
```sql
-- Create dedicated user (don't use root in production)
CREATE USER 'electrician_user'@'localhost' IDENTIFIED BY 'StrongPassword123!';

-- Grant permissions
GRANT ALL PRIVILEGES ON electrician_db.* TO 'electrician_user'@'localhost';
FLUSH PRIVILEGES;

-- Update .env
DB_USER=electrician_user
DB_PASSWORD=StrongPassword123!
```

### Connection Pooling (Production)
```javascript
// Already configured in server.js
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

### Database Backup
```bash
# Backup
mysqldump -u root -p electrician_db > backup.sql

# Restore
mysql -u root -p electrician_db < backup.sql
```

---

## 🌍 Deployment Services

### Heroku (Backend Hosting)
```bash
# Install Heroku CLI
npm install -g heroku

# Login
heroku login

# Create app
heroku create your-app-name

# Set environment variables
heroku config:set JWT_SECRET=your_secret
heroku config:set EMAIL_USER=your_email@gmail.com
# ... set all .env variables

# Deploy
git push heroku main

# View logs
heroku logs --tail
```

### Netlify (Frontend Hosting)
```bash
# 1. Build your site
npm run build

# 2. Deploy
# Drag and drop 'frontend' folder to Netlify
# Or use Netlify CLI

# 3. Configure API URL in script.js
const API_BASE = 'https://your-heroku-app.herokuapp.com/api'
```

### AWS RDS (Managed MySQL)
1. Go to AWS RDS Console
2. Create MySQL instance
3. Configure security groups
4. Get endpoint: `your-instance.xxxxx.us-east-1.rds.amazonaws.com`
5. Update DB_HOST in .env

---

## 🔒 Security Checklist

### Development
- ✅ Use .env for secrets
- ✅ Add .env to .gitignore
- ✅ Use strong passwords
- ✅ Enable CORS only for trusted domains
- ✅ Validate all inputs

### Production
- ✅ Use environment variable management (Heroku Config, AWS Secrets)
- ✅ Enable HTTPS
- ✅ Use strong JWT secrets
- ✅ Implement rate limiting
- ✅ Add request validation
- ✅ Monitor errors and logs
- ✅ Regular backups
- ✅ Update dependencies regularly

### API Security
```javascript
// Add rate limiting
const rateLimit = require('express-rate-limit');
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});
app.use('/api/', limiter);

// Add input validation
const { body, validationResult } = require('express-validator');
app.post('/api/complaints', [
  body('title').trim().isLength({ min: 5 }),
  body('email').isEmail()
], (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  // Process validated data
});
```

---

## 📊 Monitoring & Logging

### Using Winston Logger
```bash
npm install winston
```

```javascript
const winston = require('winston');

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

app.get('/api/complaints', (req, res) => {
  logger.info('Fetching complaints');
  // ... code
});
```

### Error Tracking with Sentry
```bash
npm install @sentry/node
```

```javascript
const Sentry = require('@sentry/node');
Sentry.init({ dsn: 'https://...' });

app.use(Sentry.Handlers.requestHandler());
// ... your routes
app.use(Sentry.Handlers.errorHandler());
```

---

## 🧪 Testing Email/SMS Locally

### Using Mailtrap (Free)
1. Create account at [mailtrap.io](https://mailtrap.io)
2. Get SMTP credentials from Inbox settings
3. Update .env:
```env
EMAIL_USER=your-mailtrap-username@mailtrap.io
EMAIL_PASS=your-mailtrap-password
```
4. All emails sent to inbox (not real users)

### Using Twilio Trial
- All messages go to verified numbers only
- No real SMS sent in trial mode
- Upgrade to paid for production

### Mock Services in Development
```javascript
// Mock email in development
if (process.env.NODE_ENV === 'development') {
  console.log('Email would be sent:', { to, subject, text });
  // Don't actually send
} else {
  // Send for real in production
  await sendEmail(to, subject, text);
}
```

---

## 📧 Email Templates

### Welcome Email
```html
<h1>Welcome to Smart Electrician System!</h1>
<p>Hi {{name}},</p>
<p>Your account has been successfully created.</p>
<p>Your Login OTP: {{otp}}</p>
<p>This OTP is valid for 10 minutes.</p>
```

### Complaint Confirmation
```html
<h1>Complaint Registered</h1>
<p>Your complaint #{{complaintId}} has been submitted.</p>
<p>Status: {{status}}</p>
<p>Track your complaint: {{link}}</p>
```

### Completion Notification
```html
<h1>Work Completed</h1>
<p>Your complaint #{{complaintId}} has been completed.</p>
<p>Electrician: {{electricianName}}</p>
<p>Please rate the service</p>
```

---

## 🚨 Troubleshooting Common Issues

| Issue | Cause | Solution |
|-------|-------|----------|
| Emails not sending | Wrong app password | Regenerate app password in Gmail |
| SMS failing | Unverified number | Add number in Verified Caller IDs |
| Connection timeout | Firewall blocking | Check network settings |
| JWT errors | Expired token | User needs to login again |
| CORS errors | Wrong frontend URL | Update CORS settings |
| Database error | IP not in whitelist | Add IP in RDS security group |

---

**Configuration Complete!** ✅

Your Smart Electrician System is fully configured and ready for use.

Next Steps:
1. Read [QUICK_START.md](QUICK_START.md)
2. Test the application locally
3. Review [API_DOCS.md](API_DOCS.md) for API details
4. Deploy to production when ready!