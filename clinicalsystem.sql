-- Create the database
CREATE DATABASE ClinicBookingSystem;
USE ClinicBookingSystem;

-- Table: Patients
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    address TEXT
);

-- Table: Doctors
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- Table: Appointments
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    reason TEXT,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Table: Treatments
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    description TEXT NOT NULL,
    treatment_date DATE NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- Table: Medications
CREATE TABLE Medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    UNIQUE(name, dosage)
);

-- Table: Prescriptions
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_id INT NOT NULL,
    medication_id INT NOT NULL,
    quantity INT NOT NULL,
    instructions TEXT,
    FOREIGN KEY (treatment_id) REFERENCES Treatments(treatment_id),
    FOREIGN KEY (medication_id) REFERENCES Medications(medication_id),
    UNIQUE(treatment_id, medication_id)
);

-- Sample Data: Doctors
INSERT INTO Doctors (first_name, last_name, specialty, phone, email)
VALUES 
('Alice', 'Kimani', 'Cardiology', '0712345678', 'alice.kimani@clinic.com'),
('Brian', 'Otieno', 'Dermatology', '0723456789', 'brian.otieno@clinic.com'),
('Cynthia', 'Mwende', 'Pediatrics', '0734567890', 'cynthia.mwende@clinic.com');

-- Sample Data: Patients
INSERT INTO Patients (first_name, last_name, date_of_birth, gender, phone, email, address)
VALUES 
('John', 'Mwangi', '1990-05-12', 'Male', '0745678901', 'john.mwangi@gmail.com', '123 Nairobi Street'),
('Grace', 'Wanjiku', '1985-08-22', 'Female', '0756789012', 'grace.wanjiku@gmail.com', '456 Mombasa Road'),
('David', 'Ouma', '2000-03-15', 'Male', '0767890123', 'david.ouma@gmail.com', '789 Kisumu Avenue');

-- Sample Data: Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, reason, status)
VALUES 
(1, 1, '2025-10-20 10:00:00', 'Chest pain consultation', 'Scheduled'),
(2, 2, '2025-10-21 14:30:00', 'Skin rash evaluation', 'Completed'),
(3, 3, '2025-10-22 09:00:00', 'Routine child checkup', 'Scheduled');

-- Sample Data: Treatments
INSERT INTO Treatments (appointment_id, description, treatment_date)
VALUES 
(1, 'ECG and blood pressure monitoring', '2025-10-20'),
(2, 'Topical cream application and allergy test', '2025-10-21'),
(3, 'Vaccination and growth assessment', '2025-10-22');

-- Sample Data: Medications
INSERT INTO Medications (name, dosage)
VALUES 
('Atenolol', '50mg'),
('Hydrocortisone Cream', '1%'),
('Vitamin D Drops', '400 IU');

-- Sample Data: Prescriptions
INSERT INTO Prescriptions (treatment_id, medication_id, quantity, instructions)
VALUES 
(1, 1, 30, 'Take one tablet daily after breakfast'),
(2, 2, 1, 'Apply twice daily to affected area'),
(3, 3, 1, 'Administer 1 drop daily');


--show appointments of patients with their doctors.
SELECT 
    a.appointment_id,
    a.appointment_date,
    a.reason,
    p.first_name AS patient_first_name,
    p.last_name AS patient_last_name,
    d.first_name AS doctor_first_name,
    d.last_name AS doctor_last_name,
    d.specialty
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

--Show treatments linked to appointments and patients
SELECT 
    t.treatment_id,
    t.description,
    t.treatment_date,
    a.appointment_date,
    p.first_name AS patient_name,
    d.first_name AS doctor_name
FROM Treatments t
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;



💊 3. Show prescriptions with medication and treatment details
SELECT 
    pr.prescription_id,
    m.name AS medication_name,
    m.dosage,
    pr.quantity,
    pr.instructions,
    t.description AS treatment_description,
    p.first_name AS patient_name
FROM Prescriptions pr
JOIN Medications m ON pr.medication_id = m.medication_id
JOIN Treatments t ON pr.treatment_id = t.treatment_id
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Patients p ON a.patient_id = p.patient_id;



📅 4. Show upcoming appointments for a specific doctor
SELECT 
    a.appointment_id,
    a.appointment_date,
    p.first_name AS patient_name,
    a.reason
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 1 AND a.status = 'Scheduled'
ORDER BY a.appointment_date;



-- show treatments 
SELECT 
    t.treatment_id,
    t.description,
    t.treatment_date,
    a.appointment_date,
    p.first_name AS patient_name,
    d.first_name AS doctor_name
FROM Treatments t
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

-- show prescriptions with treatment details
SELECT 
    pr.prescription_id,
    m.name AS medication_name,
    m.dosage,
    pr.quantity,
    pr.instructions,
    t.description AS treatment_description,
    p.first_name AS patient_name
FROM Prescriptions pr
JOIN Medications m ON pr.medication_id = m.medication_id
JOIN Treatments t ON pr.treatment_id = t.treatment_id
JOIN Appointments a ON t.appointment_id = a.appointment_id
JOIN Patients p ON a.patient_id = p.patient_id;

-- show upcoming appointments for a specific doctor
SELECT 
    a.appointment_id,
    a.appointment_date,
    p.first_name AS patient_name,
    a.reason
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 1 AND a.status = 'Scheduled'
ORDER BY a.appointment_date;