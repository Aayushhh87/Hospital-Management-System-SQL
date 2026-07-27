-- ============================================================
-- Hospital Management System  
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

-- ============================================================
-- TABLE: Patients
-- ============================================================

CREATE TABLE Patients (

    patient_id INT AUTO_INCREMENT PRIMARY KEY,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(50) NOT NULL,

    gender ENUM('Male','Female','Other') NOT NULL,

    date_of_birth DATE NOT NULL,

    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ),

    phone VARCHAR(15) UNIQUE NOT NULL,

    email VARCHAR(100) UNIQUE,

    address TEXT,

    city VARCHAR(50),

    emergency_contact_name VARCHAR(100),

    emergency_contact_phone VARCHAR(15),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: Rooms
-- ============================================================

CREATE TABLE Rooms (

    room_id INT AUTO_INCREMENT PRIMARY KEY,

    room_number VARCHAR(10) NOT NULL UNIQUE,

    room_type ENUM(
        'General',
        'Private',
        'ICU',
        'Emergency'
    ) NOT NULL,

    floor_number INT NOT NULL,

    daily_charge DECIMAL(10,2) NOT NULL,

    status ENUM(
        'Available',
        'Occupied',
        'Maintenance'
    ) DEFAULT 'Available',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); 

-- ============================================================
-- TABLE: Appointments
-- ============================================================

CREATE TABLE Appointments (

    appointment_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    doctor_id INT NOT NULL,

    appointment_date DATE NOT NULL,

    appointment_time TIME NOT NULL,

    appointment_status ENUM(
        'Scheduled',
        'Completed',
        'Cancelled',
        'No Show'
    ) DEFAULT 'Scheduled',

    reason VARCHAR(255),

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),

    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id)
);  

-- ============================================================
-- TABLE: Admissions
-- ============================================================

CREATE TABLE Admissions (

    admission_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    room_id INT NOT NULL,

    admission_date DATETIME NOT NULL,

    discharge_date DATETIME,

    diagnosis VARCHAR(255),

    admission_status ENUM(
        'Admitted',
        'Discharged',
        'Transferred'
    ) DEFAULT 'Admitted',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_admission_patient
        FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),

    CONSTRAINT fk_admission_room
        FOREIGN KEY (room_id)
        REFERENCES Rooms(room_id)
);

-- ============================================================
-- TABLE: Prescriptions
-- ============================================================

CREATE TABLE Prescriptions (

    prescription_id INT AUTO_INCREMENT PRIMARY KEY,

    appointment_id INT NOT NULL,

    medicine_name VARCHAR(100) NOT NULL,

    dosage VARCHAR(100) NOT NULL,

    frequency VARCHAR(100),

    duration_days INT,

    instructions TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_prescription_appointment
        FOREIGN KEY (appointment_id)
        REFERENCES Appointments(appointment_id)
);

-- ============================================================
-- TABLE: Medical_Records
-- ============================================================

CREATE TABLE Medical_Records (

    record_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    doctor_id INT NOT NULL,

    diagnosis TEXT,

    treatment TEXT,

    allergies TEXT,

    blood_pressure VARCHAR(20),

    temperature DECIMAL(4,1),

    weight DECIMAL(5,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_record_patient
        FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),

    CONSTRAINT fk_record_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id)
);

-- ============================================================
-- TABLE: Billing
-- ============================================================

CREATE TABLE Billing (

    bill_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    admission_id INT,

    total_amount DECIMAL(10,2) NOT NULL,

    discount DECIMAL(10,2) DEFAULT 0,

    tax DECIMAL(10,2) DEFAULT 0,

    final_amount DECIMAL(10,2) NOT NULL,

    payment_status ENUM(
        'Pending',
        'Paid',
        'Refunded'
    ) DEFAULT 'Pending',

    payment_method ENUM(
        'Cash',
        'Card',
        'UPI',
        'Insurance'
    ),

    bill_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_bill_patient
        FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),

    CONSTRAINT fk_bill_admission
        FOREIGN KEY (admission_id)
        REFERENCES Admissions(admission_id)
);

