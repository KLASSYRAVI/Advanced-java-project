-- =====================================================================
-- HSTA Database Script
-- Purpose: Helpdesk Support Ticket Automation project schema
-- Follows: Pure MySQL with simple constraints
-- =====================================================================

CREATE DATABASE IF NOT EXISTS hsta_db;
USE hsta_db;

-- 1. USER Table: Stores all participants (Users, Agents, Admins)
-- user_id (PK): Unique ID for each person
-- name: Full name of the user
-- email: Used for login, must be unique
-- password: Plain text password (for simplicity in viva)
-- role: USER, AGENT, or ADMIN
-- created_at: When the user registered
CREATE TABLE USER (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('USER', 'AGENT', 'ADMIN') NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. SLA_CONFIG Table: Defines response/resolution times per priority
-- config_id (PK): Unique ID for each policy
-- priority_level: Priority level (LOW, MEDIUM, HIGH, CRITICAL)
-- response_time: Expected time to acknowledge ticket (hours)
-- resolution_time: Expected time to solve ticket (hours)
CREATE TABLE sla_config (
    config_id INT PRIMARY KEY AUTO_INCREMENT,
    priority_level VARCHAR(50) UNIQUE NOT NULL,
    response_time INT NOT NULL,
    resolution_time INT NOT NULL
);

-- 3. TICKET Table: Core table for issues raised by users
-- ticket_id (PK): Unique ticket reference
-- title: Short summary of the issue
-- description: Full details of the problem
-- category: Software, Hardware, Network, etc.
-- priority: Auto-calculated by keywords
-- status: Workflow state (OPEN, ASSIGNED, IN_PROGRESS, RESOLVED, CLOSED)
-- raised_by (FK): Link to USER table (user who raised it)
-- assigned_to (FK): Link to USER table (agent handling it)
-- sla_deadline: Auto-calculated time for resolution
-- resolved_at: Timestamp when ticket was RESOLVED
CREATE TABLE TICKET (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    priority ENUM('LOW', 'MEDIUM', 'HIGH', 'CRITICAL'),
    status ENUM('OPEN', 'ASSIGNED', 'IN_PROGRESS', 'RESOLVED', 'CLOSED') DEFAULT 'OPEN',
    raised_by INT NOT NULL,
    assigned_to INT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    sla_deadline DATETIME,
    resolved_at DATETIME NULL,
    FOREIGN KEY (raised_by) REFERENCES USER(user_id),
    FOREIGN KEY (assigned_to) REFERENCES USER(user_id)
);

-- 4. COMMENT Table: For communication between user and agent
-- comment_id (PK): Unique ID for each note
-- ticket_id (FK): Which ticket this note belongs to
-- commented_by (FK): Who wrote the comment
-- comment_text: The actual message
CREATE TABLE COMMENT (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT NOT NULL,
    commented_by INT NOT NULL,
    comment_text TEXT NOT NULL,
    commented_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
    FOREIGN KEY (commented_by) REFERENCES USER(user_id)
);

-- 5. KNOWLEDGE_BASE Table: FAQ and troubleshooting articles
-- article_id (PK): Unique ID for each FAQ
-- title: FAQ subject
-- content: Troubleshooting steps
-- created_by (FK): Agent/Admin who wrote it
CREATE TABLE KNOWLEDGE_BASE (
    article_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(100),
    created_by INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES USER(user_id)
);

-- =====================================================================
-- SAMPLE DATA INJECTION
-- =====================================================================

-- 3 Users: User, Agent, Admin
INSERT INTO USER (name, email, password, role) VALUES 
('Vidhya Sharma', 'user@hsta.com', 'user123', 'USER'),
('Rahul Agent', 'agent@hsta.com', 'agent123', 'AGENT'),
('Suresh Admin', 'admin@hsta.com', 'admin123', 'ADMIN');

-- 4 SLA row policies
INSERT INTO sla_config (priority_level, response_time, resolution_time) VALUES 
('LOW', 48, 120),
('MEDIUM', 24, 72),
('HIGH', 8, 24),
('CRITICAL', 2, 8);

-- 5 Sample Tickets
INSERT INTO TICKET (title, description, category, priority, status, raised_by, assigned_to, sla_deadline) VALUES 
('Gmail not working', 'My email inbox is not loading since morning.', 'Software', 'HIGH', 'OPEN', 1, NULL, DATE_ADD(NOW(), INTERVAL 24 HOUR)),
('Server down', 'Unable to access the HR portal.', 'Network', 'CRITICAL', 'ASSIGNED', 1, 2, DATE_ADD(NOW(), INTERVAL 8 HOUR)),
('Laptop Screen Flickering', 'My laptop screen flickers when I move the lid.', 'Hardware', 'MEDIUM', 'IN_PROGRESS', 1, 2, DATE_ADD(NOW(), INTERVAL 72 HOUR)),
('Request for Intranet access', 'I need access to the employee portal.', 'Software', 'LOW', 'RESOLVED', 1, 2, DATE_ADD(NOW(), INTERVAL 120 HOUR)),
('Mouse replacement', 'My wireless mouse has stopped working.', 'Hardware', 'LOW', 'CLOSED', 1, 2, DATE_ADD(NOW(), INTERVAL 120 HOUR));

-- 3 Sample Comments
INSERT INTO COMMENT (ticket_id, commented_by, comment_text) VALUES 
(2, 2, 'I am looking into the server issue. Please wait.'),
(2, 1, 'Thanks, it is urgent for payroll.'),
(4, 2, 'Access has been granted. Closing the ticket.');

-- 3 Knowledge Base Articles
INSERT INTO KNOWLEDGE_BASE (title, content, category, created_by) VALUES 
('How to reset password', 'Go to profile settings and click on Change Password.', 'Software', 3),
('Printer Setup Guide', 'Connect via USB or follow the WIFI setup wizard in the menu.', 'Hardware', 3),
('VPN Not Connecting', 'Make sure you are using the latest GlobalProtect client.', 'Network', 2);
