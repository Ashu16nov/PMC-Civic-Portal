-- Online Complaint Management System MySQL Schema
-- Generated for Spring Boot + JPA + Hibernate

CREATE DATABASE IF NOT EXISTS ocms_db;
USE ocms_db;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL DEFAULT '',
    phone VARCHAR(20) NOT NULL DEFAULT '',
    role VARCHAR(20) NOT NULL DEFAULT 'ROLE_USER',
    blocked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Complaints Table
CREATE TABLE IF NOT EXISTS complaints (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    complaint_id VARCHAR(50) UNIQUE NOT NULL,
    user_id BIGINT NOT NULL,
    user_name VARCHAR(100) DEFAULT 'Anonymous Citizen',
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    district VARCHAR(100) DEFAULT NULL,
    ward VARCHAR(50) DEFAULT NULL,
    location VARCHAR(255) DEFAULT NULL,
    image_path VARCHAR(255) DEFAULT NULL,
    admin_note TEXT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_complaint_id (complaint_id),
    INDEX idx_user_id_fk (user_id),
    CONSTRAINT fk_complaints_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Feedback Table
CREATE TABLE IF NOT EXISTS feedback (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) DEFAULT 'Anonymous',
    rating INT DEFAULT 5,
    feedback TEXT NOT NULL,
    component VARCHAR(100) DEFAULT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seeding Default Users
-- Default Admin Password: Admin@123 (BCrypt hashed)
-- Default Citizen Password: Test@123 (BCrypt hashed)
-- Admin Hash: $2a$10$Lw9pQhN27U6BqJ8b1oPGeOfzVb3s/rN7Y5d/m3q.eL19X.1j7l7pC
-- Citizen Hash: $2a$10$nQDzD911C1L/3s5HkWtNzeS03P.3v/vW9sN6q9g/u19X.1j7l7pC

INSERT INTO users (user_id, name, username, password, email, phone, role, blocked)
VALUES 
('user-admin-1', 'System Administrator', 'Admin', '$2b$10$djXBPMVYQh51lmTcQlOwFumY8pvShw3acEA276ixlqfXqijMs0k2G', 'admin@pmc.bihar.gov.in', '9999999999', 'ROLE_ADMIN', FALSE)
ON DUPLICATE KEY UPDATE user_id=user_id;

INSERT INTO users (user_id, name, username, password, email, phone, role, blocked)
VALUES 
('user-citizen-1', 'Ashu Kumar', 'ashu', '$2a$10$nQDzD911C1L/3s5HkWtNzeS03P.3v/vW9sN6q9g/u19X.1j7l7pC', 'ashu@gmail.com', '9876543210', 'ROLE_USER', FALSE)
ON DUPLICATE KEY UPDATE user_id=user_id;

-- Seeding Sample Complaints
INSERT INTO complaints (complaint_id, user_id, user_name, title, description, category, status, district, ward, location, image_path, admin_note)
VALUES
('CMP73628392', 2, 'Ashu Kumar', 'Garbage piled up on main road', 'Garbage has not been collected for over 5 days, causing severe foul smell and health hazards.', 'Garbage Collection', 'Pending', 'Patna', 'Ward 3', 'Boring Road, Near Petrol Pump', NULL, NULL),
('CMP84729103', 2, 'Ashu Kumar', 'Streetlights not working', 'Three streetlights in our lane are completely dead, making it unsafe for residents at night.', 'Street Light', 'In Progress', 'Patna', 'Ward 5', 'Gandhi Maidan Sector B', NULL, 'Grievance assigned to ward electrical contractor.'),
('CMP92837411', 2, 'Ashu Kumar', 'Water pipeline leakage', 'Clean drinking water is leaking from the main pipe junction, flooding the local lane.', 'Water Supply', 'Resolved', 'Patna', 'Ward 1', 'Bailey Road Near High Court', NULL, 'Leakage plugged and pipeline repaired successfully.')
ON DUPLICATE KEY UPDATE complaint_id=complaint_id;

-- Seeding Sample Feedback
INSERT INTO feedback (name, rating, feedback, component, is_read)
VALUES
('Anonymous Citizen', 5, 'Excellent app! Very responsive and transparent grievance resolutions.', 'Citizen Dashboard', FALSE),
('Ashu Kumar', 4, 'The status updates are helpful. Would love an option to upload multiple photos.', 'Register Complaint', TRUE)
ON DUPLICATE KEY UPDATE id=id;
