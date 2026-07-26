-- ============================================================
-- Hospital Management System Database
-- Database: hospital_db
-- Author: Aayush Kumar
-- ============================================================
DROP DATABASE IF EXISTS hospital_db;

CREATE DATABASE IF NOT EXISTS hospital_db;

USE hospital_db;

-- ============================================================
-- TABLE: Roles
-- ============================================================

CREATE TABLE Roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: Users
-- ============================================================

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,

    username VARCHAR(50) NOT NULL UNIQUE,

    email VARCHAR(100) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    role_id INT NOT NULL,

    is_active BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_role
    FOREIGN KEY (role_id)
    REFERENCES Roles(role_id)
);

-- ============================================================
-- TABLE: Departments
-- ============================================================

CREATE TABLE Departments (

    department_id INT AUTO_INCREMENT PRIMARY KEY,

    department_name VARCHAR(100) NOT NULL UNIQUE,

    location VARCHAR(100),

    contact_number VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: Doctors
-- ============================================================

CREATE TABLE Doctors (

    doctor_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT UNIQUE,

    department_id INT NOT NULL,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(50) NOT NULL,

    gender ENUM('Male','Female','Other'),

    phone VARCHAR(20) UNIQUE,

    email VARCHAR(100) UNIQUE,

    specialization VARCHAR(100) NOT NULL,

    qualification VARCHAR(100),

    experience_years INT DEFAULT 0,

    consultation_fee DECIMAL(10,2),

    hire_date DATE,

    status ENUM('Available','On Leave','Inactive')
    DEFAULT 'Available',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_doctor_user
    FOREIGN KEY (user_id)
    REFERENCES Users(user_id),

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);