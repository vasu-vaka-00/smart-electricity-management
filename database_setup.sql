-- Smart Electrician System Database Setup
-- Run this SQL script to create the database and tables

-- Create Database
CREATE DATABASE IF NOT EXISTS electrician_db;
USE electrician_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    role ENUM('customer', 'electrician', 'admin') DEFAULT 'customer',
    state VARCHAR(100),
    district VARCHAR(100),
    region VARCHAR(100),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    otp VARCHAR(6),
    otpExpiry DATETIME,
    isVerified BOOLEAN DEFAULT false,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role)
);

-- Complaints Table
CREATE TABLE IF NOT EXISTS complaints (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customerId INT NOT NULL,
    electricianId INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    issue VARCHAR(500),
    beforePhoto VARCHAR(255),
    afterPhoto VARCHAR(255),
    status ENUM('pending', 'assigned', 'in_progress', 'completed', 'closed') DEFAULT 'pending',
    priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
    state VARCHAR(100),
    district VARCHAR(100),
    region VARCHAR(100),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    rating INT,
    review TEXT,
    raiseDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignedDate DATETIME,
    completedDate DATETIME,
    closeDate DATETIME,
    FOREIGN KEY (customerId) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (electricianId) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_customerId (customerId),
    INDEX idx_electricianId (electricianId),
    INDEX idx_status (status),
    INDEX idx_raiseDate (raiseDate)
);

-- Notifications Table
CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId INT NOT NULL,
    complaintId INT,
    type VARCHAR(50),
    message TEXT,
    isRead BOOLEAN DEFAULT false,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (complaintId) REFERENCES complaints(id) ON DELETE SET NULL,
    INDEX idx_userId (userId),
    INDEX idx_isRead (isRead)
);

-- Work Images Table
CREATE TABLE IF NOT EXISTS workImages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    complaintId INT NOT NULL,
    electricianId INT NOT NULL,
    imagePath VARCHAR(255) NOT NULL,
    description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    FOREIGN KEY (complaintId) REFERENCES complaints(id) ON DELETE CASCADE,
    FOREIGN KEY (electricianId) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_work_complaintId (complaintId),
    INDEX idx_work_electricianId (electricianId)
);

-- Location History Table
CREATE TABLE IF NOT EXISTS locationHistory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    electricianId INT NOT NULL,
    complaintId INT,
    latitude DECIMAL(10, 8) NOT NULL,
    longitude DECIMAL(11, 8) NOT NULL,
    accuracy DECIMAL(5, 2),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (electricianId) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (complaintId) REFERENCES complaints(id) ON DELETE CASCADE,
    INDEX idx_loc_electricianId (electricianId),
    INDEX idx_loc_complaintId (complaintId)
);

-- Sample Admin User (Password: admin123)
INSERT INTO users (email, password, name, phone, role, state, district, region, isVerified) 
VALUES ('admin@electrician.com', '$2a$10$...', 'Admin User', '+919876543210', 'admin', 'Maharashtra', 'Mumbai', 'Central', true);

-- Grant Privileges
GRANT ALL PRIVILEGES ON electrician_db.* TO 'root'@'localhost';
FLUSH PRIVILEGES;

-- Display success message
SELECT 'Database setup complete! Tables created successfully.' as status;