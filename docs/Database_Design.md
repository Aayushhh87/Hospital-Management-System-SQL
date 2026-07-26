# Database Design

This document describes the architectural planning for a production-quality Hospital Management System database. It focuses on real-world business modeling, data integrity, flexibility, and scalability. No SQL code, no table creation statements, and no data inserts are included.

## 1. Design Objectives

The database should model a realistic hospital environment where clinical, operational, financial, and administrative processes are connected. The design prioritizes:

- Clear ownership of data
- Strong relationships between business entities
- Reduced redundancy through normalization
- Future readiness for reporting, automation, and multi-location growth

---

## 2. Entity Design

### Patients
- Purpose: Represents individuals receiving care at the hospital.
- Primary Key: PatientID
- Important Attributes: FullName, DateOfBirth, Gender, ContactNumber, Email, Address, BloodGroup, EmergencyContact, MaritalStatus, RegistrationDate
- Relationships: One patient can have many appointments, admissions, medical records, bills, and insurance records.
- Business Rules:
  - A patient must have a unique identifier.
  - A patient cannot have duplicate active registrations in the same hospital instance.
  - Emergency contact information should be present for inpatient admission.

### Doctors
- Purpose: Represents licensed physicians and specialists responsible for diagnosis and treatment.
- Primary Key: DoctorID
- Important Attributes: FullName, Specialization, LicenseNumber, ContactNumber, Email, DepartmentID, HireDate, Status
- Relationships: A doctor can attend many appointments and create many medical records, prescriptions, and lab orders. A doctor usually belongs to one department, though larger systems may support multiple departmental associations.
- Business Rules:
  - A doctor must have a valid professional identifier.
  - Only active doctors should be assigned to new appointments.
  - A doctor cannot be scheduled in overlapping appointments without conflict handling.

### Departments
- Purpose: Groups hospital services into functional units such as Cardiology, Emergency, Pediatrics, or Radiology.
- Primary Key: DepartmentID
- Important Attributes: DepartmentName, Description, HeadDoctorID, Location, Capacity, Status
- Relationships: One department can have many doctors, many staff members, many rooms, and many appointments.
- Business Rules:
  - Department names should be unique within the hospital.
  - A department cannot be deleted if it still has active staff or doctors.

### Appointments
- Purpose: Records scheduled consultations between patients and doctors.
- Primary Key: AppointmentID
- Important Attributes: AppointmentDateTime, Purpose, Status, DoctorID, PatientID, DepartmentID, Notes
- Relationships: Each appointment belongs to one patient and one doctor, and may be associated with one department.
- Business Rules:
  - An appointment cannot be scheduled if the doctor is unavailable.
  - Appointment status must be tracked as pending, confirmed, completed, cancelled, or no-show.

### Admissions
- Purpose: Tracks hospital stays for patients who are admitted for inpatient care.
- Primary Key: AdmissionID
- Important Attributes: AdmissionDate, DischargeDate, AdmissionType, Reason, RoomID, PatientID, DoctorID, Status
- Relationships: One admission belongs to one patient and one room, and may be linked to one attending doctor and many medical records or bills.
- Business Rules:
  - A patient cannot be admitted to an occupied room if the room is unavailable.
  - Discharge date must not be earlier than the admission date.
  - A discharge should not be recorded without an active admission.

### Rooms
- Purpose: Represents physical rooms or beds used for patient care.
- Primary Key: RoomID
- Important Attributes: RoomNumber, RoomType, DepartmentID, Capacity, AvailabilityStatus, DailyRate
- Relationships: One room belongs to one department and can have many admissions over time.
- Business Rules:
  - Room availability must be managed carefully for admissions.
  - A room can only be assigned to one active admission at a time.

### Medical Records
- Purpose: Stores clinical notes, diagnoses, treatment summaries, and visit history.
- Primary Key: MedicalRecordID
- Important Attributes: RecordDate, Summary, Diagnosis, TreatmentPlan, DoctorID, PatientID, AdmissionID, RecordType
- Relationships: One medical record belongs to one patient and one doctor, and may be linked to one admission and many lab tests or prescriptions.
- Business Rules:
  - Medical records must be traceable to a patient and a responsible doctor.
  - Sensitive clinical content should be protected and auditable.

### Medicines
- Purpose: Represents drugs and pharmaceutical items available in the hospital inventory or pharmacy system.
- Primary Key: MedicineID
- Important Attributes: MedicineName, GenericName, Category, UnitPrice, StockQuantity, ExpiryDate, Manufacturer
- Relationships: A medicine can appear in many prescriptions and a prescription can include many medicines.
- Business Rules:
  - Stock quantity should not become negative.
  - Expiry dates should be monitored for medication availability.

### Prescriptions
- Purpose: Records medications prescribed to a patient during treatment.
- Primary Key: PrescriptionID
- Important Attributes: PrescriptionDate, DoctorID, PatientID, Status, Notes
- Relationships: A prescription belongs to one patient and one doctor, and may include many medicines.
- Business Rules:
  - A prescription should not be issued without a valid doctor-patient relationship.
  - Prescription status should reflect whether it is active, completed, or cancelled.

### Bills
- Purpose: Represents the financial account for services rendered to the patient.
- Primary Key: BillID
- Important Attributes: BillDate, TotalAmount, Currency, Status, PatientID, AdmissionID, InsuranceClaimStatus
- Relationships: One bill belongs to one patient and may be linked to one admission, many payments, and many bill line items.
- Business Rules:
  - A bill must not be created without a valid patient or service reference.
  - Bill status should reflect pending, partially paid, paid, or cancelled.

### Payments
- Purpose: Records financial transactions that settle a bill.
- Primary Key: PaymentID
- Important Attributes: PaymentDate, Amount, PaymentMethod, TransactionReference, Status, BillID
- Relationships: Each payment belongs to one bill.
- Business Rules:
  - Total payments must not exceed the total bill amount unless an overpayment is explicitly allowed.
  - Payment method and transaction reference should be captured for audit purposes.

### Insurance
- Purpose: Stores insurance coverage and policy information for patients.
- Primary Key: InsuranceID
- Important Attributes: PolicyNumber, ProviderName, CoverageType, StartDate, EndDate, Status, PatientID
- Relationships: One insurance record may cover one patient directly, while larger systems may support many patients through policy associations.
- Business Rules:
  - Insurance coverage should be validated against its effective date range.
  - Expired policies should not be used for new claims.

### Lab Tests
- Purpose: Tracks diagnostic investigations requested for a patient.
- Primary Key: LabTestID
- Important Attributes: TestName, TestDate, Result, Status, MedicalRecordID, DoctorID
- Relationships: A lab test belongs to one medical record and one doctor, and may be associated with one patient indirectly through the medical record.
- Business Rules:
  - A lab test should not be recorded without a valid medical record reference.
  - Test status should indicate pending, in-progress, completed, or cancelled.

### Staff
- Purpose: Represents non-physician employees such as nurses, receptionists, and administrators.
- Primary Key: StaffID
- Important Attributes: FullName, RoleID, DepartmentID, ContactNumber, Email, HireDate, Status
- Relationships: One staff member belongs to one department and one role, though larger organizations may allow cross-department participation.
- Business Rules:
  - Staff members should have a defined employment status.
  - Access to sensitive data should be controlled by role and department.

### Roles
- Purpose: Defines user responsibilities and access permissions.
- Primary Key: RoleID
- Important Attributes: RoleName, Description, PermissionLevel
- Relationships: One role can be assigned to many users and many staff members.
- Business Rules:
  - Role names should be unique.
  - Roles must reflect least-privilege principles for security.

### Users (Authentication)
- Purpose: Represents the login accounts used for system access.
- Primary Key: UserID
- Important Attributes: Username, PasswordHash, IsActive, LastLogin, RoleID, StaffID, CreatedAt
- Relationships: One user belongs to one role and may be linked to one staff member.
- Business Rules:
  - Users must be uniquely identified.
  - Inactive users should not be allowed to authenticate.
  - Passwords should never be stored in plain text.

---

## 3. ER Diagram (Mermaid)

```mermaid
erDiagram
    PATIENT ||--o{ APPOINTMENT : books
    PATIENT ||--o{ ADMISSION : receives
    PATIENT ||--o{ MEDICAL_RECORD : has
    PATIENT ||--o{ BILL : owes
    PATIENT ||--o{ INSURANCE : holds

    DOCTOR ||--o{ APPOINTMENT : attends
    DOCTOR ||--o{ MEDICAL_RECORD : writes
    DOCTOR ||--o{ PRESCRIPTION : issues
    DOCTOR ||--o{ LAB_TEST : orders
    DOCTOR }o--|| DEPARTMENT : belongs_to

    DEPARTMENT ||--o{ STAFF : employs
    DEPARTMENT ||--o{ ROOMS : contains
    DEPARTMENT ||--o{ APPOINTMENT : hosts

    ROOM ||--o{ ADMISSION : accommodates

    MEDICAL_RECORD ||--o{ PRESCRIPTION : references
    MEDICAL_RECORD ||--o{ LAB_TEST : contains

    PRESCRIPTION }o--o{ MEDICINE : includes
    BILL ||--o{ PAYMENT : receives
    BILL }o--|| INSURANCE : linked_to

    STAFF ||--o{ USER : owns
    ROLE ||--o{ USER : assigns
    STAFF }o--|| ROLE : has
```

---

## 4. Relationship Explanation

### One-to-One Relationships
- A user account is typically associated with one staff member.
- A room may be associated with one active admission at a time, although historical admissions can be linked over time.
- A patient may maintain one primary insurance policy record in a simplified implementation, although many healthcare systems allow multiple policies.

### One-to-Many Relationships
- One patient can have many appointments.
- One patient can have many admissions.
- One patient can have many medical records.
- One patient can have many bills.
- One doctor can have many appointments and many medical records.
- One department can contain many doctors, staff, and rooms.
- One bill can have many payments.
- One medical record can have many lab tests and prescriptions.
- One prescription can include many medicines through a line-item concept.

### Many-to-Many Relationships
- A doctor can be associated with multiple departments in larger institutions, while a department can have many doctors.
- A prescription can contain many medicines, and one medicine can appear in many prescriptions.
- A patient can have multiple insurance policies, and one policy can cover multiple patients.
- A medical record can involve multiple treatments, and one treatment can apply to multiple records in a broader model.

### Junction Concept
Where many-to-many relationships exist, a supporting association entity should be used to keep the model normalized and explicit. Examples include:
- PrescriptionItem for prescription-medicine associations
- DoctorDepartmentAssignment for doctors and departments
- PatientInsuranceCoverage for patients and insurance policies

---

## 5. Normalization up to 3NF

### 1NF - First Normal Form
Each table should store atomic values and avoid repeating groups.
- A patient should not have multiple phone numbers stored in one column.
- A prescription should not embed multiple medicines as a comma-separated list.
- Appointment history should not be stored as repeating fields inside the patient record.

### 2NF - Second Normal Form
Every non-key attribute should depend on the full primary key.
- A prescription line item should not repeat patient or doctor information if that data already belongs to the prescription header.
- A bill line item should not duplicate patient identity if the parent bill already identifies the patient.

### 3NF - Third Normal Form
No non-key attribute should depend on another non-key attribute.
- Department names should be stored in a department entity rather than repeated across doctors and staff.
- Insurance provider details should be stored in a normalized insurance entity rather than duplicated in each bill or patient record.
- Role descriptions should not be repeated in multiple user records when a centralized role entity can hold that information.

### Why This Matters
Normalization reduces duplication, improves consistency, simplifies updates, and makes reporting easier. In a healthcare environment, this is critical for data quality and compliance.

---

## 6. Future Scalability Improvements

To make the system more production-ready and enterprise-grade, the following enhancements should be considered:

- Multi-hospital or multi-branch support with shared and localized data models
- Audit logging for every clinical and financial transaction
- Role-based access control with finer-grained permissions
- Data warehouse layers for analytics, forecasting, and reporting
- Integration points for pharmacy systems, insurance providers, and lab services
- Historical versioning for medical records and billing adjustments
- Partitioning and indexing strategies for high-volume transactional workloads
- Stronger compliance features for privacy, retention, and encryption standards

---

## 7. Architectural Summary

This design treats the hospital as a connected ecosystem of clinical care, administration, and finance. The architecture is structured to support both day-to-day operations and future expansion into analytics, automation, and enterprise integration. It is suitable for a strong portfolio presentation because it reflects realistic business rules and professional database design principles.
