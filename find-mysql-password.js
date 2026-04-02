// Try to connect with common MySQL passwords
const mysql = require('mysql2/promise');

const commonPasswords = [
  '',           // Empty password
  'root',       // Most common
  'password',   // Common password
  '123456',     // Common number
  '12345678',   // Common number
  'admin',      // Admin password
  'mysql',      // MySQL default
  'P@ssw0rd',   // Common pattern
];

async function tryConnections() {
  console.log('🔍 Testing common MySQL passwords...\n');
  
  for (const password of commonPasswords) {
    try {
      console.log(`⏳ Trying password: "${password || '(empty)'}"`);
      
      const connection = await mysql.createConnection({
        host: '127.0.0.1',
        user: 'root',
        password: password,
        database: 'electrician_db'
      });
      
      await connection.end();
      
      console.log(`✅ SUCCESS! Password is: "${password || '(empty)'}"`);
      console.log('\n📝 Update your .env file with:');
      console.log(`DB_PASSWORD=${password}`);
      return password;
      
    } catch (error) {
      // Silently try next password
    }
  }
  
  console.log('❌ No common passwords worked.\n');
  console.log('📋 Options:');
  console.log('1. Run: PowerShell -ExecutionPolicy Bypass ./reset-mysql-password.ps1');
  console.log('2. Manually check your MySQL installation password');
  console.log('3. Check MySQL configuration file: C:\\ProgramData\\MySQL\\MySQL Server 8.0\\my.ini');
}

tryConnections();
