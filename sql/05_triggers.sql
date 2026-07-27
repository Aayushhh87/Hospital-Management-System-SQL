USE hospital_db;

-- ============================================================
-- TRIGGER 1
-- Calculate Final Amount Automatically
-- ============================================================

DELIMITER $$

CREATE TRIGGER trg_calculate_final_amount
BEFORE INSERT ON Billing
FOR EACH ROW
BEGIN
    SET NEW.final_amount = NEW.total_amount - NEW.discount + NEW.tax;
END $$

DELIMITER ;

-- ============================================================
-- TRIGGER 2
-- Room becomes Occupied after Admission
-- ============================================================

DELIMITER $$

CREATE TRIGGER trg_room_occupied
AFTER INSERT ON Admissions
FOR EACH ROW
BEGIN
    UPDATE Rooms
    SET status='Occupied'
    WHERE room_id=NEW.room_id;
END $$

DELIMITER ;

-- ============================================================
-- TRIGGER 3
-- Room becomes Available after Discharge
-- ============================================================

DELIMITER $$

CREATE TRIGGER trg_room_available
AFTER UPDATE ON Admissions
FOR EACH ROW
BEGIN
    IF NEW.admission_status='Discharged' THEN

        UPDATE Rooms
        SET status='Available'
        WHERE room_id=NEW.room_id;

    END IF;
END $$

DELIMITER ;

-- ============================================================
-- TRIGGER 4
-- Appointment Completed Log
-- (Automatically creates a basic Medical Record)
-- ============================================================

DELIMITER $$

CREATE TRIGGER trg_create_medical_record
AFTER UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF NEW.appointment_status='Completed'
    AND OLD.appointment_status<>'Completed' THEN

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
        (
            NEW.patient_id,
            NEW.doctor_id,
            'Pending Diagnosis',
            'To Be Updated',
            'Not Available',
            NULL,
            NULL,
            NULL
        );

    END IF;

END $$

DELIMITER ;

