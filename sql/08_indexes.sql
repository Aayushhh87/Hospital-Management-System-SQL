USE hospital_db;

-- ============================================================
-- INDEXES
-- ============================================================

-- Doctors
CREATE INDEX idx_doctor_department
ON Doctors(department_id);

CREATE INDEX idx_doctor_specialization
ON Doctors(specialization);

-- Patients
CREATE INDEX idx_patient_phone
ON Patients(phone);

CREATE INDEX idx_patient_city
ON Patients(city);

-- Appointments
CREATE INDEX idx_appointment_date
ON Appointments(appointment_date);

CREATE INDEX idx_appointment_doctor
ON Appointments(doctor_id);

CREATE INDEX idx_appointment_patient
ON Appointments(patient_id);

-- Billing
CREATE INDEX idx_payment_status
ON Billing(payment_status);

-- Admissions
CREATE INDEX idx_room
ON Admissions(room_id);

