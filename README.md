# Clinic Booking System (SQL)

This project contains a single SQL script that creates a simple clinic booking database, inserts sample data and provides example queries.

File:
- [clinicalsystem.sql](clinicalsystem.sql)

Schema overview (tables defined in [clinicalsystem.sql](clinicalsystem.sql)):
- [`Patients`](clinicalsystem.sql) — patient data (patient_id, first_name, last_name, date_of_birth, gender, phone, email, address)  
- [`Doctors`](clinicalsystem.sql) — doctors (doctor_id, first_name, last_name, specialty, phone, email)  
- [`Appointments`](clinicalsystem.sql) — appointments linking patients and doctors (appointment_id, patient_id, doctor_id, appointment_date, reason, status)  
- [`Treatments`](clinicalsystem.sql) — treatments tied to appointments (treatment_id, appointment_id, description, treatment_date)  
- [`Medications`](clinicalsystem.sql) — medication master (medication_id, name, dosage)  
- [`Prescriptions`](clinicalsystem.sql) — prescriptions linking treatments to medications (prescription_id, treatment_id, medication_id, quantity, instructions)

What the script does
1. Creates the database `ClinicBookingSystem` and switches to it. See [clinicalsystem.sql](clinicalsystem.sql).  
2. Creates the six tables above with appropriate primary keys, foreign keys and unique constraints. See [clinicalsystem.sql](clinicalsystem.sql).  
3. Inserts sample data for doctors, patients, appointments, treatments, medications and prescriptions. See [clinicalsystem.sql](clinicalsystem.sql).  
4. Includes example SELECT queries demonstrating common reporting:
   - appointments with patient & doctor details (in [clinicalsystem.sql](clinicalsystem.sql))  
   - treatments linked to appointments, patients and doctors (in [clinicalsystem.sql](clinicalsystem.sql))  
   - prescriptions with medication & treatment details (in [clinicalsystem.sql](clinicalsystem.sql))  
   - upcoming appointments for a specific doctor (change the `doctor_id` value) (in [clinicalsystem.sql](clinicalsystem.sql))

How to run
- Using the MySQL client:
  1. Open a terminal.
  2. Run: `mysql -u <user> -p < clinicalsystem.sql`  
     or: connect to mysql and run `SOURCE /full/path/to/clinicalsystem.sql;`
- In GUI tools (MySQL Workbench, phpMyAdmin): open the file [clinicalsystem.sql](clinicalsystem.sql) and execute the script.

Notes & troubleshooting
- The script uses AUTO_INCREMENT and FOREIGN KEYs (InnoDB). If you get foreign-key errors, ensure the storage engine supports FK constraints (InnoDB) and that you run the script in a fresh database (or drop existing tables first).
- Dates/times in sample data use the 2025 dates shown in [clinicalsystem.sql](clinicalsystem.sql); update as needed.
- To list upcoming appointments for a different doctor, change the `WHERE a.doctor_id = 1` clause in the example query inside [clinicalsystem.sql](clinicalsystem.sql).

License / Attribution
- This single-file SQL project is intended as a learning/demo dataset and schema for a clinic booking system. See [clinicalsystem.sql](clinicalsystem.sql) for full details.