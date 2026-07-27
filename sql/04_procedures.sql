USE hospital_db;

-- ============================================================
-- STORED PROCEDURE 1 : Get Doctor By Department
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetDoctorsByDepartment(
    IN dept_name VARCHAR(100)
)
BEGIN
    SELECT
        d.doctor_id,
        CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
        d.specialization,
        d.consultation_fee
    FROM Doctors d
    JOIN Departments dep
        ON d.department_id = dep.department_id
    WHERE dep.department_name = dept_name;
END $$

DELIMITER ;

-- ============================================================
-- STORED PROCEDURE 2 : Get Patient Billing
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetPatientBill(
    IN p_patient_id INT
)
BEGIN
    SELECT
        bill_id,
        total_amount,
        discount,
        tax,
        final_amount,
        payment_status,
        payment_method
    FROM Billing
    WHERE patient_id = p_patient_id;
END $$

DELIMITER ;

-- ============================================================
-- STORED PROCEDURE 3 : Available Rooms
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetAvailableRooms()
BEGIN
    SELECT
        room_number,
        room_type,
        floor_number,
        daily_charge
    FROM Rooms
    WHERE status='Available';
END $$

DELIMITER ;

-- ============================================================
-- STORED PROCEDURE 4 : Doctor Appointment History
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetDoctorAppointments(
    IN p_doctor_id INT
)
BEGIN
    SELECT
        a.appointment_id,
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        a.appointment_date,
        a.appointment_time,
        a.appointment_status,
        a.reason
    FROM Appointments a
    JOIN Patients p
        ON a.patient_id = p.patient_id
    WHERE a.doctor_id = p_doctor_id
    ORDER BY a.appointment_date DESC;
END $$

DELIMITER ;

-- ============================================================
-- STORED PROCEDURE 5 : Hospital Dashboard Summary
-- ============================================================

DELIMITER $$

CREATE PROCEDURE HospitalSummary()
BEGIN
    SELECT COUNT(*) AS TotalDoctors FROM Doctors;

    SELECT COUNT(*) AS TotalPatients FROM Patients;

    SELECT COUNT(*) AS TotalAppointments FROM Appointments;

    SELECT COUNT(*) AS TotalAdmissions FROM Admissions;

    SELECT SUM(final_amount) AS TotalRevenue
    FROM Billing;
END $$

DELIMITER ;

