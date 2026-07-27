USE hospital_db;

-- ============================================================
-- INSERT INTO Roles
-- ============================================================

INSERT INTO Roles (role_name, description)
VALUES
('Admin', 'System Administrator'),
('Doctor', 'Hospital Doctor'),
('Receptionist', 'Front Desk Staff'),
('Nurse', 'Hospital Nurse');

-- ============================================================
-- INSERT INTO Users
-- ============================================================

INSERT INTO Users
(username, email, password_hash, role_id)
VALUES
('admin','admin@hospital.com','admin123',1),

('dr_rajesh','rajesh@hospital.com','doctor123',2),
('dr_priya','priya@hospital.com','doctor123',2),
('dr_amit','amit@hospital.com','doctor123',2),
('dr_neha','neha@hospital.com','doctor123',2),
('dr_ravi','ravi@hospital.com','doctor123',2),

('reception1','reception@hospital.com','recep123',3),

('nurse1','nurse1@hospital.com','nurse123',4),
('nurse2','nurse2@hospital.com','nurse123',4);

-- ============================================================
-- INSERT INTO Departments
-- ============================================================

INSERT INTO Departments
(department_name, location, contact_number)
VALUES
('Cardiology','Block A','0114001001'),
('Neurology','Block B','0114001002'),
('Orthopedics','Block C','0114001003'),
('Pediatrics','Block D','0114001004'),
('General Medicine','Block E','0114001005');

-- ============================================================
-- INSERT INTO Doctors
-- ============================================================

INSERT INTO Doctors
(
user_id,
department_id,
first_name,
last_name,
gender,
phone,
email,
specialization,
qualification,
experience_years,
consultation_fee,
hire_date,
status
)
VALUES

(2,1,'Rajesh','Sharma','Male',
'9876543210',
'rajesh@hospital.com',
'Cardiologist',
'MBBS, MD',
12,
800,
'2022-01-15',
'Available'),

(3,2,'Priya','Verma','Female',
'9876543211',
'priya@hospital.com',
'Neurologist',
'MBBS, DM',
10,
900,
'2021-08-20',
'Available'),

(4,3,'Amit','Singh','Male',
'9876543212',
'amit@hospital.com',
'Orthopedic Surgeon',
'MBBS, MS',
9,
700,
'2020-05-18',
'Available'),

(5,4,'Neha','Kapoor','Female',
'9876543213',
'neha@hospital.com',
'Pediatrician',
'MBBS, MD',
8,
650,
'2023-02-10',
'Available'),

(6,5,'Ravi','Kumar','Male',
'9876543214',
'ravi@hospital.com',
'General Physician',
'MBBS',
15,
600,
'2019-11-05',
'Available');

-- ============================================================
-- INSERT INTO Patients
-- ============================================================

INSERT INTO Patients
(
first_name,
last_name,
gender,
date_of_birth,
blood_group,
phone,
email,
address,
city,
emergency_contact_name,
emergency_contact_phone
)
VALUES

('Rahul','Gupta','Male','1998-05-12','B+',
'9991111111',
'rahul@gmail.com',
'Lajpat Nagar',
'Delhi',
'Ramesh Gupta',
'8881111111'),

('Sneha','Sharma','Female','2000-02-08','O+',
'9992222222',
'sneha@gmail.com',
'Sector 62',
'Noida',
'Sunil Sharma',
'8882222222'),

('Mohit','Verma','Male','1995-11-20','A+',
'9993333333',
'mohit@gmail.com',
'DLF Phase 2',
'Gurugram',
'Rohit Verma',
'8883333333'),

('Pooja','Singh','Female','1999-07-15','AB+',
'9994444444',
'pooja@gmail.com',
'NIT',
'Faridabad',
'Anil Singh',
'8884444444'),

('Ankit','Yadav','Male','2001-03-25','O-',
'9995555555',
'ankit@gmail.com',
'Raj Nagar',
'Ghaziabad',
'Suresh Yadav',
'8885555555');

-- ============================================================
-- INSERT INTO Rooms
-- ============================================================

INSERT INTO Rooms
(room_number,room_type,floor_number,daily_charge,status)
VALUES
('101','General',1,1200,'Available'),
('102','Private',1,2500,'Occupied'),
('201','ICU',2,6000,'Available'),
('202','Emergency',2,4500,'Maintenance'),
('301','Private',3,3000,'Available');

-- ============================================================
-- INSERT INTO Appointments
-- ============================================================

INSERT INTO Appointments
(
patient_id,
doctor_id,
appointment_date,
appointment_time,
appointment_status,
reason,
notes
)
VALUES

(1,1,'2026-07-28','10:00:00','Scheduled',
'Chest Pain',
'First Visit'),

(2,2,'2026-07-28','11:00:00','Completed',
'Migraine',
'Medication Prescribed'),

(3,3,'2026-07-29','09:30:00','Scheduled',
'Knee Pain',
'X-Ray Required'),

(4,4,'2026-07-29','12:00:00','Completed',
'Fever',
'Recovered'),

(5,5,'2026-07-30','15:00:00','Cancelled',
'Routine Checkup',
'Patient Cancelled');

-- ============================================================
-- INSERT INTO Admissions
-- ============================================================

INSERT INTO Admissions
(
patient_id,
room_id,
admission_date,
discharge_date,
diagnosis,
admission_status
)
VALUES

(1,2,'2026-07-20 09:00:00',
'2026-07-23 12:00:00',
'Heart Disease',
'Discharged'),

(2,3,'2026-07-18 10:00:00',
'2026-07-22 11:00:00',
'Brain Infection',
'Discharged'),

(3,5,'2026-07-21 08:30:00',
NULL,
'Fracture',
'Admitted');

-- ============================================================
-- INSERT INTO Prescriptions
-- ============================================================

INSERT INTO Prescriptions
(
appointment_id,
medicine_name,
dosage,
frequency,
duration_days,
instructions
)
VALUES

(1,'Aspirin','1 Tablet','Twice Daily',10,'After Food'),

(2,'Paracetamol','2 Tablets','Three Times Daily',5,'Drink Water'),

(3,'Calcium','1 Tablet','Once Daily',30,'Morning'),

(4,'Azithromycin','1 Tablet','Once Daily',5,'Night'),

(5,'Vitamin D','1 Capsule','Once Weekly',30,'Morning');

-- ============================================================
-- INSERT INTO Medical_Records
-- ============================================================

INSERT INTO Medical_Records
(
patient_id,
doctor_id,
diagnosis,
treatment,
allergies,
blood_pressure,
temperature,
weight
)
VALUES

(1,1,'Heart Disease','Medication','None','120/80',98.6,72),

(2,2,'Migraine','Pain Killers','Dust','118/79',98.2,60),

(3,3,'Fracture','Surgery','None','122/81',99.0,75),

(4,4,'Viral Fever','Rest','Pollen','119/78',100.1,58),

(5,5,'General Checkup','Vitamin','None','117/76',98.4,68);

-- ============================================================
-- INSERT INTO Billing
-- ============================================================

INSERT INTO Billing
(
patient_id,
admission_id,
total_amount,
discount,
tax,
final_amount,
payment_status,
payment_method
)
VALUES

(1,1,25000,1000,1200,25200,'Paid','Card'),

(2,2,18000,500,900,18400,'Paid','UPI'),

(3,3,42000,0,2100,44100,'Pending','Insurance');

