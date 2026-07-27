USE hospital_db;

-- ============================================================
-- BASIC QUERIES
-- ============================================================

-- 1. Show all doctors
SELECT * FROM Doctors;

-- 2. Show all patients
SELECT * FROM Patients;

-- 3. Show available rooms
SELECT * FROM Rooms
WHERE status='Available';

-- 4. Show female patients
SELECT * FROM Patients
WHERE gender='Female';

-- 5. Doctors with more than 10 years experience
SELECT first_name,last_name,specialization,experience_years
FROM Doctors
WHERE experience_years>10;

-- ============================================================
-- ORDER BY
-- ============================================================

-- 6. Doctors by consultation fee
SELECT first_name,last_name,consultation_fee
FROM Doctors
ORDER BY consultation_fee DESC;

-- 7. Patients ordered by name
SELECT *
FROM Patients
ORDER BY first_name;

-- ============================================================
-- JOINS
-- ============================================================

-- 8. Doctor with Department
SELECT
d.doctor_id,
CONCAT(d.first_name,' ',d.last_name) AS Doctor,
dep.department_name
FROM Doctors d
JOIN Departments dep
ON d.department_id=dep.department_id;

-- 9. Patient with Appointment
SELECT
CONCAT(p.first_name,' ',p.last_name) AS Patient,
a.appointment_date,
a.appointment_time,
a.appointment_status
FROM Patients p
JOIN Appointments a
ON p.patient_id=a.patient_id;

-- 10. Doctor Appointment List
SELECT
CONCAT(d.first_name,' ',d.last_name) AS Doctor,
a.appointment_date,
a.reason
FROM Doctors d
JOIN Appointments a
ON d.doctor_id=a.doctor_id;

-- 11. Patient Billing Details
SELECT
CONCAT(p.first_name,' ',p.last_name) AS Patient,
b.final_amount,
b.payment_status
FROM Patients p
JOIN Billing b
ON p.patient_id=b.patient_id;

-- ============================================================
-- AGGREGATE FUNCTIONS
-- ============================================================

-- 12. Total Patients
SELECT COUNT(*) AS TotalPatients
FROM Patients;

-- 13. Total Doctors
SELECT COUNT(*) AS TotalDoctors
FROM Doctors;

-- 14. Average Consultation Fee
SELECT AVG(consultation_fee) AS AvgFee
FROM Doctors;

-- 15. Highest Bill
SELECT MAX(final_amount) AS HighestBill
FROM Billing;

-- 16. Total Revenue
SELECT SUM(final_amount) AS TotalRevenue
FROM Billing;

-- ============================================================
-- GROUP BY
-- ============================================================

-- 17. Doctors in each department
SELECT
department_id,
COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY department_id;

-- 18. Patients by Blood Group
SELECT
blood_group,
COUNT(*) AS TotalPatients
FROM Patients
GROUP BY blood_group;

-- ============================================================
-- SUBQUERY
-- ============================================================

-- 19. Doctor with highest consultation fee
SELECT *
FROM Doctors
WHERE consultation_fee=
(
SELECT MAX(consultation_fee)
FROM Doctors
);

-- ============================================================
-- HAVING
-- ============================================================

-- 20. Departments having at least one doctor
SELECT
department_id,
COUNT(*) AS Doctors
FROM Doctors
GROUP BY department_id
HAVING COUNT(*)>=1;

-- ============================================================
-- MULTI TABLE JOIN
-- ============================================================

-- 21. Appointment Details
SELECT
CONCAT(p.first_name,' ',p.last_name) AS Patient,
CONCAT(d.first_name,' ',d.last_name) AS Doctor,
dep.department_name,
a.appointment_date,
a.appointment_status
FROM Appointments a
JOIN Patients p
ON a.patient_id=p.patient_id
JOIN Doctors d
ON a.doctor_id=d.doctor_id
JOIN Departments dep
ON d.department_id=dep.department_id;

-- ============================================================
-- DATE QUERY
-- ============================================================

-- 22. Today's Appointments
SELECT *
FROM Appointments
WHERE appointment_date=CURDATE();

-- ============================================================
-- LIKE
-- ============================================================

-- 23. Doctors whose name starts with R
SELECT *
FROM Doctors
WHERE first_name LIKE 'R%';

-- ============================================================
-- BETWEEN
-- ============================================================

-- 24. Bills between 10000 and 30000
SELECT *
FROM Billing
WHERE final_amount BETWEEN 10000 AND 30000;

-- ============================================================
-- LIMIT
-- ============================================================

-- 25. Top 3 expensive doctors
SELECT
first_name,
last_name,
consultation_fee
FROM Doctors
ORDER BY consultation_fee DESC
LIMIT 3;

