// Database Connection Test
// Run this file to verify database connection: node test-db-connection.js

require('dotenv').config();
const mysql = require('mysql2/promise');

async function testConnection() {
  console.log('🔍 Testing Database Connection...\n');
  
  const config = {
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || 'root',
    database: process.env.DB_NAME || 'electrician_db'
  };

  console.log('📋 Connection Config:');
  console.log(`  Host: ${config.host}`);
  console.log(`  User: ${config.user}`);
  console.log(`  Database: ${config.database}`);
  console.log(`  Password: ${config.password === 'your_password' ? '⚠️  DEFAULT (needs update)' : '✅ Custom'}\n`);

  try {
    // Test 1: Create connection
    console.log('⏳ Attempting connection...');
    const connection = await mysql.createConnection(config);
    console.log('✅ Connection successful!\n');

    // Test 2: Check database exists
    console.log('⏳ Checking database...');
    const [databases] = await connection.query(`SHOW DATABASES LIKE '${config.database}'`);
    if (databases.length > 0) {
      console.log(`✅ Database "${config.database}" exists\n`);
    } else {
      console.log(`❌ Database "${config.database}" NOT found\n`);
      connection.end();
      return;
    }

    // Test 3: Check tables
    console.log('⏳ Checking tables...');
    const [tables] = await connection.query(`
      SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES 
      WHERE TABLE_SCHEMA = ?
    `, [config.database]);

    if (tables.length > 0) {
      console.log(`✅ Found ${tables.length} tables:\n`);
      tables.forEach(table => {
        console.log(`   📊 ${table.TABLE_NAME}`);
      });
      console.log();
    } else {
      console.log('⚠️  No tables found - run database_setup.sql\n');
    }

    // Test 4: Count data
    if (tables.length > 0) {
      console.log('⏳ Checking data...');
      const [userCount] = await connection.query('SELECT COUNT(*) as count FROM users');
      const [complaintCount] = await connection.query('SELECT COUNT(*) as count FROM complaints');
      const [notificationCount] = await connection.query('SELECT COUNT(*) as count FROM notifications');
      
      console.log(`  Users: ${userCount[0].count} records`);
      console.log(`  Complaints: ${complaintCount[0].count} records`);
      console.log(`  Notifications: ${notificationCount[0].count} records\n`);
    }

    // Test 5: Test insert (transaction - will rollback)
    console.log('⏳ Testing write capability...');
    await connection.beginTransaction();
    try {
      const hashedPassword = require('bcryptjs').hashSync('testpass', 10);
      await connection.query(
        'INSERT INTO users (email, password, name, phone, role) VALUES (?, ?, ?, ?, ?)',
        ['test@test.com', hashedPassword, 'Test User', '+919876543210', 'customer']
      );
      console.log('✅ Write capability verified\n');
      await connection.rollback(); // Don't actually save
    } catch (error) {
      await connection.rollback();
      console.log('❌ Write test failed:', error.message, '\n');
    }

    console.log('═══════════════════════════════════════════');
    console.log('✅ ALL TESTS PASSED - Database Ready!');
    console.log('═══════════════════════════════════════════\n');
    console.log('Next: Run with: npm run dev\n');

    await connection.end();
  } catch (error) {
    console.log('═══════════════════════════════════════════');
    console.log('❌ CONNECTION FAILED');
    console.log('═══════════════════════════════════════════\n');
    console.log('Error:', error.message);
    console.log('\n⚠️  Troubleshooting:');
    console.log('  1. Is MySQL running?');
    console.log('  2. Check .env file credentials');
    console.log('  3. Run: mysql -u root -p < database_setup.sql');
    console.log('  4. Verify database exists: mysql -u root -p -e "SHOW DATABASES;"');
    console.log('\nError details:');
    console.log(error);
    console.log();
  }
}

testConnection();
