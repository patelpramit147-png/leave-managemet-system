-- ============================================================
--  Leave Management System - Database Setup
--  Run this script in MySQL before deploying the application
-- ============================================================

CREATE DATABASE IF NOT EXISTS leave_management;
USE leave_management;

-- -----------------------------------------------
-- Table: employees
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS employees (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100)        NOT NULL,
    email       VARCHAR(150)        NOT NULL UNIQUE,
    password    VARCHAR(255)        NOT NULL,
    role        ENUM('EMPLOYEE','ADMIN') NOT NULL DEFAULT 'EMPLOYEE',
    created_at  TIMESTAMP           DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------
-- Table: leave_requests
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS leave_requests (
    leaveId     INT AUTO_INCREMENT PRIMARY KEY,
    employeeId  INT                 NOT NULL,
    fromDate    DATE                NOT NULL,
    toDate      DATE                NOT NULL,
    reason      TEXT                NOT NULL,
    status      ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
    appliedOn   TIMESTAMP           DEFAULT CURRENT_TIMESTAMP,
    updatedOn   TIMESTAMP           DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee
        FOREIGN KEY (employeeId) REFERENCES employees(id)
        ON DELETE CASCADE
);

-- -----------------------------------------------
-- Seed: Default Admin Account
-- Password: admin123  (store hashed in production)
-- -----------------------------------------------
INSERT INTO employees (name, email, password, role)
VALUES ('Admin User', 'admin@company.com', 'admin123', 'ADMIN')
ON DUPLICATE KEY UPDATE id = id;

-- -----------------------------------------------
-- Seed: Sample Employee Account
-- Password: emp123
-- -----------------------------------------------
INSERT INTO employees (name, email, password, role)
VALUES ('John Doe', 'john@company.com', 'emp123', 'EMPLOYEE')
ON DUPLICATE KEY UPDATE id = id;
