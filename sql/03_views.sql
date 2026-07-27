USE hospital_db;

-- ============================================================
-- VIEW 1 : Doctor Department View
-- ============================================================

CREATE VIEW doctor_department_view AS
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    dep.department_name,
    d.specialization,
    d.consultation_fee,
    d.status
FROM Doctors d
JOIN Departments dep
ON d.department_id = dep.department_id;

-- ============================================================
-- VIEW 2 : Patient Appointment View
-- ============================================================

CREATE VIEW patient_appointment_view AS
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    a.appointment_date,
    a.appointment_time,
    a.appointment_status,
    a.reason
FROM Appointments a
JOIN Patients p
ON a.patient_id = p.patient_id
JOIN Doctors d
ON a.doctor_id = d.doctor_id;

-- ============================================================
-- VIEW 3 : Billing Summary View
-- ============================================================

CREATE VIEW billing_summary_view AS
SELECT
    b.bill_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    b.final_amount,
    b.payment_status,
    b.payment_method,
    b.bill_date
FROM Billing b
JOIN Patients p
ON b.patient_id = p.patient_id;

