# 🚀 **DEPLOYMENT CHECKLIST - Smart Electrician System**

## **PRE-DEPLOYMENT (Development)**

### **Local Testing**
- [x] Register users with phone number
- [x] Login with phone
- [x] Submit complaints
- [x] Upload photos
- [x] View complaints
- [x] Update status
- [x] Test all roles (Customer, Electrician, Admin)
- [x] Verify notifications
- [x] Check file storage
- [x] Test error handling

### **Documentation Ready**
- [x] API_DOCS.md - API reference
- [x] QUICK_START.md - Quick setup
- [x] SYSTEM_ARCHITECTURE.md - Architecture overview
- [x] PRODUCTION_DEPLOYMENT_GUIDE.md - Deployment steps
- [x] TESTING_COMPLETE_REPORT.md - Test results

### **Code Ready**
- [x] All features implemented
- [x] Error handling in place
- [x] Input validation working
- [x] Security measures enabled
- [x] Logging configured
- [x] Comments added

---

## **DEPLOYMENT PHASE 1 - Server Setup**

### **Infrastructure**
- [ ] Obtain server/hosting (AWS, DigitalOcean, Linode, etc.)
- [ ] Server specs: Min 2GB RAM, 2 CPU cores
- [ ] Ubuntu 20.04 LTS or CentOS recommended
- [ ] SSH access configured
- [ ] Firewall enabled

### **Software Installation**
- [ ] Install Node.js (v14+)
  ```bash
  curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
  sudo apt-get install -y nodejs
  ```
- [ ] Install MySQL
  ```bash
  sudo apt-get install mysql-server
  ```
- [ ] Install Nginx (web server)
  ```bash
  sudo apt-get install nginx
  ```
- [ ] Install PM2 (process manager)
  ```bash
  sudo npm install -g pm2
  ```

### **Security Setup**
- [ ] Configure SSH key-based authentication
- [ ] Set up firewall rules (UFW)
  ```bash
  sudo ufw allow 22/tcp  # SSH
  sudo ufw allow 80/tcp  # HTTP
  sudo ufw allow 443/tcp # HTTPS
  sudo ufw enable
  ```
- [ ] Install Fail2Ban (brute force protection)
- [ ] Configure SSL/HTTPS

---

## **DEPLOYMENT PHASE 2 - Application Setup**

### **Clone Repository**
- [ ] Clone from Git
  ```bash
  cd /var/www
  git clone <your-repo> electrician_app
  cd electrician_app
  ```
- [ ] Verify all files present
- [ ] Check file permissions

### **Install Dependencies**
- [ ] Install npm packages
  ```bash
  npm install
  ```
- [ ] Verify no errors
- [ ] Check `package-lock.json` created

### **Database Setup**
- [ ] Create MySQL database
  ```bash
  mysql -u root -p < database_setup.sql
  ```
- [ ] Create database user (not root)
  ```bash
  mysql -u root -p
  CREATE USER 'electrician'@'localhost' IDENTIFIED BY 'secure_password';
  GRANT ALL PRIVILEGES ON electrician_db.* TO 'electrician'@'localhost';
  FLUSH PRIVILEGES;
  ```
- [ ] Test connection
- [ ] Verify tables created

### **Configuration**
- [ ] Create `/var/www/electrician_app/.env` file
- [ ] Update with production values:
  ```
  PORT=5000
  NODE_ENV=production
  
  # Database
  DB_HOST=localhost
  DB_USER=electrician
  DB_PASSWORD=secure_password
  DB_NAME=electrician_db
  
  # JWT
  JWT_SECRET=your-long-random-secret-key
  
  # Optional: Twilio SMS
  TWILIO_ACCOUNT_SID=ACxxxx
  TWILIO_AUTH_TOKEN=xxxx
  TWILIO_PHONE=+1234567890
  
  # Optional: Email
  EMAIL_USER=your-email@gmail.com
  EMAIL_PASS=app-password
  ```
- [ ] Verify all secrets are strong
- [ ] Never commit `.env` to git

---

## **DEPLOYMENT PHASE 3 - Web Server Configuration**

### **Nginx Setup**
- [ ] Create nginx config
  ```bash
  sudo nano /etc/nginx/sites-available/electrician
  ```
- [ ] Copy configuration:
  ```nginx
  server {
      listen 80;
      server_name electrician.example.com;
      
      location / {
          root /var/www/electrician_app/frontend;
          try_files $uri $uri/ =404;
      }
      
      location /api {
          proxy_pass http://localhost:5000;
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
      }
      
      location /uploads {
          alias /var/www/electrician_app/backend/uploads;
      }
  }
  ```
- [ ] Enable site: `sudo ln -s /etc/nginx/sites-available/electrician /etc/nginx/sites-enabled/`
- [ ] Test config: `sudo nginx -t`
- [ ] Restart Nginx: `sudo service nginx restart`

### **SSL/HTTPS Setup**
- [ ] Install Certbot
  ```bash
  sudo apt-get install certbot python3-certbot-nginx
  ```
- [ ] Get SSL certificate
  ```bash
  sudo certbot --nginx -d electrician.example.com
  ```
- [ ] Test auto-renewal: `sudo certbot renew --dry-run`
- [ ] Verify HTTPS works

---

## **DEPLOYMENT PHASE 4 - Application Launch**

### **Start Backend with PM2**
- [ ] Start the app
  ```bash
  cd /var/www/electrician_app
  pm2 start backend/server.js --name "electrician-api"
  ```
- [ ] Verify it's running
  ```bash
  pm2 list
  ```
- [ ] Save PM2 config
  ```bash
  pm2 save
  pm2 startup
  ```
- [ ] Set to restart on reboot
  ```bash
  sudo env PATH=$PATH:/usr/bin /usr/lib/node_modules/pm2/bin/pm2 startup systemd -u ubuntu --hp /home/ubuntu
  ```

### **Verify Services**
- [ ] Backend: `curl http://localhost:5000/api/health`
- [ ] Nginx: `sudo service nginx status`
- [ ] MySQL: `sudo service mysql status`
- [ ] Web access: Visit https://electrician.example.com

---

## **DEPLOYMENT PHASE 5 - Post-Deployment**

### **Testing on Production**
- [ ] [ ] Test register/login
- [ ] [ ] Test submit complaint
- [ ] [ ] Test file upload
- [ ] [ ] Test all role dashboards
- [ ] [ ] Verify data persists
- [ ] [ ] Check error handling
- [ ] [ ] Verify HTTPS working
- [ ] [ ] Check performance

### **Monitoring & Logs**
- [ ] [ ] Set up log rotation
  ```bash
  sudo nano /etc/logrotate.d/electrician
  ```
- [ ] [ ] Monitor disk space
- [ ] [ ] Check memory usage
- [ ] [ ] Set up email alerts
- [ ] [ ] Enable PM2 monitoring
  ```bash
  pm2 install pm2-logrotate
  ```

### **Backups**
- [ ] [ ] Create daily database backups
  ```bash
  0 2 * * * mysqldump -u electrician -p<password> electrician_db > /backups/electrician_$(date +\%Y\%m\%d).sql
  ```
- [ ] [ ] Backup application files
- [ ] [ ] Backup SSL certificates
- [ ] [ ] Test backup restoration

### **Security Hardening**
- [ ] [ ] Update all packages
  ```bash
  sudo apt-get update
  sudo apt-get upgrade
  ```
- [ ] [ ] Disable root login
- [ ] [ ] Configure auto-updates
- [ ] [ ] Set up intrusion detection
- [ ] [ ] Enable file integrity monitoring

---

## **DEPLOYMENT PHASE 6 - Domain & DNS**

### **Domain Setup**
- [ ] [ ] Register domain
- [ ] [ ] Update nameservers to point to your server
- [ ] [ ] Create DNS records:
  ```
  A Record: electrician.example.com → your-server-ip
  MX Record: (if using email)
  ```
- [ ] [ ] Verify DNS propagation (24-48 hours)
- [ ] [ ] Test SSL certificate validity

---

## **DEPLOYMENT PHASE 7 - Monitoring**

### **Set Up Monitoring Tools**
- [ ] [ ] Install New Relic / DataDog / Prometheus
- [ ] [ ] Configure alerts for:
  - [ ] CPU usage > 80%
  - [ ] Memory usage > 85%
  - [ ] Disk space > 90%
  - [ ] API response time > 1s
  - [ ] Error rate > 1%

### **Health Checks**
- [ ] [ ] Set up external health checks
- [ ] [ ] Monitor API endpoint
- [ ] [ ] Check database connectivity
- [ ] [ ] Verify file storage availability

---

## **FINAL CHECKLIST**

### **Before Going Live**
- [ ] All tests passed
- [ ] HTTPS enabled
- [ ] Database configured
- [ ] Backups scheduled
- [ ] Monitoring active
- [ ] Error handling working
- [ ] Performance acceptable
- [ ] Documentation complete
- [ ] Team trained on system
- [ ] Support contact info published

### **After Going Live**
- [ ] Monitor first 24 hours closely
- [ ] Check error logs daily
- [ ] Verify backups running
- [ ] Gather user feedback
- [ ] Be ready to rollback if needed

---

## **ROLLBACK PLAN**

*If deployment fails:*

1. Stop PM2 app
   ```bash
   pm2 delete electrician-api
   ```

2. Restore from backup
   ```bash
   mysql -u electrician -p < /backups/electrician_backup.sql
   ```

3. Revert code
   ```bash
   git checkout previous-tag
   npm install
   pm2 start backend/server.js
   ```

4. Notify users

---

## **QUICK COMMANDS REFERENCE**

```bash
# Start/Stop/Restart
pm2 start electrician-api    # Start
pm2 stop electrician-api     # Stop
pm2 restart electrician-api  # Restart
pm2 logs electrician-api -f  # View logs

# Database
mysql -u electrician -p electrician_db    # Connect
SHOW TABLES;                              # List tables
SELECT COUNT(*) FROM users;               # Count users

# Nginx
sudo nginx -t           # Test config
sudo service nginx restart
sudo service nginx status

# System
df -h               # Disk space
top                 # Memory/CPU
netstat -tuln       # Open ports

# Backup
mysqldump -u electrician -p electrician_db > backup.sql
```

---

## **SUPPORT CONTACTS**

- **Technical Issues:** Check TROUBLESHOOTING.md
- **API Issues:** Check API_DOCS.md
- **Architecture Questions:** Check SYSTEM_ARCHITECTURE.md
- **Deployment Help:** Check PRODUCTION_DEPLOYMENT_GUIDE.md

---

**Status: ✅ READY FOR PRODUCTION DEPLOYMENT**

*Save this checklist and follow step-by-step for successful deployment.*