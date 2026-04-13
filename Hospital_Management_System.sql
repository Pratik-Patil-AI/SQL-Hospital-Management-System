-- Hospital Management System
DROP DATABASE IF EXISTS HospitalManagementSystem;
CREATE DATABASE IF NOT EXISTS HospitalManagementSystem;
USE HospitalManagementSystem;

-- ============================================================
-- Tables
-- ============================================================

CREATE TABLE IF NOT EXISTS Patients (
    patient_id        INT PRIMARY KEY,
    name              VARCHAR(100),
    dob               DATE,
    gender            VARCHAR(10),
    phone_number      VARCHAR(20),
    email             VARCHAR(100),
    address           VARCHAR(200),
    registration_date DATE
);

CREATE TABLE IF NOT EXISTS Doctors (
    doctor_id        INT PRIMARY KEY,
    name             VARCHAR(100),
    specialization   VARCHAR(100),
    phone_number     VARCHAR(20),
    email            VARCHAR(100),
    available_days   VARCHAR(100),
    consultation_fee DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Doctor_Department (
    doctor_id     INT,
    department_id INT,
    FOREIGN KEY (doctor_id)     REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE IF NOT EXISTS Appointments (
    appointment_id   INT PRIMARY KEY,
    patient_id       INT,
    doctor_id        INT,
    appointment_date DATE,
    status           ENUM('Scheduled','Completed','Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

CREATE TABLE IF NOT EXISTS Medical_Records (
    record_id      INT PRIMARY KEY,
    patient_id     INT,
    doctor_id      INT,
    diagnosis      VARCHAR(255),
    prescription   VARCHAR(255),
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

CREATE TABLE IF NOT EXISTS Billing (
    invoice_id     INT PRIMARY KEY,
    patient_id     INT,
    appointment_id INT,
    amount         DECIMAL(10,2),
    payment_status ENUM('Paid','Pending','Cancelled'),
    payment_date   DATE,
    FOREIGN KEY (patient_id)     REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);


-- ============================================================
-- Insert Data
-- ============================================================

-- Patients
INSERT INTO Patients VALUES
(1,  'Aarav Shah',     '1990-03-12', 'Male',   '9876543210', 'aarav.shah@email.com',    '12 MG Road, Mumbai',         '2023-01-05'),
(2,  'Priya Mehta',    '1985-07-22', 'Female', '9823456781', 'priya.mehta@email.com',   '45 Park Street, Delhi',      '2023-02-14'),
(3,  'Rohan Patel',    '1978-11-03', 'Male',   '9812345672', 'rohan.patel@email.com',   '7 Lake View, Ahmedabad',     '2022-06-20'),
(4,  'Sneha Iyer',     '1995-05-18', 'Female', '9801234563', 'sneha.iyer@email.com',    '23 Anna Nagar, Chennai',     '2024-01-10'),
(5,  'Vikram Rao',     '1970-09-30', 'Male',   '9790123454', 'vikram.rao@email.com',    '8 Jubilee Hills, Hyderabad', '2021-11-25'),
(6,  'Kavya Nair',     '2000-01-15', 'Female', '9779012345', 'kavya.nair@email.com',    '3 Marine Drive, Kochi',      '2023-07-08'),
(7,  'Arjun Sharma',   '1988-04-27', 'Male',   '9768901236', 'arjun.sharma@email.com', '56 Civil Lines, Jaipur',     '2022-09-15'),
(8,  'Deepika Verma',  '1993-12-09', 'Female', '9757890127', 'deepika.verma@email.com','11 Sector 22, Chandigarh',   '2024-03-01'),
(9,  'Manish Gupta',   '1965-08-14', 'Male',   '9746789018', 'manish.gupta@email.com', '9 Mall Road, Shimla',        '2021-05-30'),
(10, 'Anjali Singh',   '1998-06-23', 'Female', '9735678909', 'anjali.singh@email.com', '14 Gandhi Nagar, Bhopal',    '2023-10-12');

-- Doctors
INSERT INTO Doctors VALUES
(1, 'Dr. Ramesh Kumar',  'Cardiology',  '9911223344', 'ramesh.kumar@hospital.com',  'Mon,Wed,Fri', 1500.00),
(2, 'Dr. Sunita Joshi',  'Neurology',   '9922334455', 'sunita.joshi@hospital.com',  'Tue,Thu,Sat', 1800.00),
(3, 'Dr. Anil Verma',    'Dermatology', '9933445566', 'anil.verma@hospital.com',    'Mon,Tue,Wed', 1200.00),
(4, 'Dr. Meena Pillai',  'Orthopedics', '9944556677', 'meena.pillai@hospital.com',  'Wed,Thu,Fri', 1400.00),
(5, 'Dr. Suresh Nair',   'Pediatrics',  '9955667788', 'suresh.nair@hospital.com',   'Mon,Wed,Sat', 1000.00),
(6, 'Dr. Lakshmi Rao',   'Gynecology',  '9966778899', 'lakshmi.rao@hospital.com',   'Tue,Thu,Fri', 1600.00),
(7, 'Dr. Kiran Desai',   'Oncology',    '9977889900', 'kiran.desai@hospital.com',   'Mon,Thu,Sat', 2000.00),
(8, 'Dr. Pooja Sharma',  'Dermatology', '9988990011', 'pooja.sharma@hospital.com',  'Tue,Wed,Fri', 1100.00);

-- Departments
INSERT INTO Departments VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Dermatology'),
(4, 'Orthopedics'),
(5, 'Pediatrics'),
(6, 'Gynecology'),
(7, 'Oncology');

-- Doctor_Department
INSERT INTO Doctor_Department VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 3);

-- Appointments
INSERT INTO Appointments VALUES
(1,  1,  1, '2024-01-10', 'Completed'),
(2,  2,  2, '2024-01-15', 'Completed'),
(3,  3,  3, '2024-02-05', 'Completed'),
(4,  4,  4, '2024-02-20', 'Scheduled'),
(5,  5,  5, '2024-03-01', 'Completed'),
(6,  6,  6, '2024-03-10', 'Cancelled'),
(7,  7,  7, '2024-03-18', 'Completed'),
(8,  8,  1, '2024-03-25', 'Scheduled'),
(9,  9,  2, '2024-04-02', 'Completed'),
(10, 10, 3, '2024-04-10', 'Scheduled'),
(11, 1,  5, '2024-04-15', 'Completed'),
(12, 2,  7, '2024-04-20', 'Completed'),
(13, 3,  1, '2023-06-10', 'Cancelled');

-- Medical_Records
INSERT INTO Medical_Records VALUES
(1,  1,  1, 'Hypertension',         'Amlodipine 5mg',        '2024-01-10'),
(2,  2,  2, 'Migraine',             'Sumatriptan 50mg',      '2024-01-15'),
(3,  3,  3, 'Eczema',               'Hydrocortisone cream',  '2024-02-05'),
(4,  5,  5, 'Viral Fever',          'Paracetamol 500mg',     '2024-03-01'),
(5,  7,  7, 'Lymphoma',             'Chemotherapy Protocol', '2024-03-18'),
(6,  9,  2, 'Epilepsy',             'Levetiracetam 500mg',   '2024-04-02'),
(7,  1,  5, 'Seasonal Allergy',     'Cetirizine 10mg',       '2024-04-15'),
(8,  2,  7, 'Breast Cancer',        'Tamoxifen 20mg',        '2024-04-20'),
(9,  3,  1, 'Chest Pain',           'Aspirin 75mg',          '2023-06-10'),
(10, 4,  4, 'Knee Ligament Injury', 'Ibuprofen 400mg',       '2024-02-20');

-- Billing
INSERT INTO Billing VALUES
(1,  1,  1,  1500.00, 'Paid',      '2024-01-10'),
(2,  2,  2,  1800.00, 'Paid',      '2024-01-15'),
(3,  3,  3,  1200.00, 'Paid',      '2024-02-05'),
(4,  4,  4,  1400.00, 'Pending',   NULL),
(5,  5,  5,  1000.00, 'Paid',      '2024-03-01'),
(6,  6,  6,   800.00, 'Cancelled', NULL),
(7,  7,  7,  2000.00, 'Paid',      '2024-03-18'),
(8,  8,  8,  1500.00, 'Pending',   NULL),
(9,  9,  9,  1800.00, 'Paid',      '2024-04-02'),
(10, 10, 10, 1200.00, 'Pending',   NULL),
(11, 1,  11, 1000.00, 'Paid',      '2024-04-15'),
(12, 2,  12, 2000.00, 'Paid',      '2024-04-20'),
(13, 3,  13,  600.00, 'Cancelled', NULL);


-- ============================================================
-- Representing the Data
-- ============================================================

SELECT * FROM Patients;
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- | patient_id | name          | dob        | gender | phone_number | email                     | address                      | registration_date |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- |          1 | Aarav Shah    | 1990-03-12 | Male   | 9876543210   | aarav.shah@email.com      | 12 MG Road, Mumbai           | 2023-01-05        |
-- |          2 | Priya Mehta   | 1985-07-22 | Female | 9823456781   | priya.mehta@email.com     | 45 Park Street, Delhi        | 2023-02-14        |
-- |          3 | Rohan Patel   | 1978-11-03 | Male   | 9812345672   | rohan.patel@email.com     | 7 Lake View, Ahmedabad       | 2022-06-20        |
-- |          4 | Sneha Iyer    | 1995-05-18 | Female | 9801234563   | sneha.iyer@email.com      | 23 Anna Nagar, Chennai       | 2024-01-10        |
-- |          5 | Vikram Rao    | 1970-09-30 | Male   | 9790123454   | vikram.rao@email.com      | 8 Jubilee Hills, Hyderabad   | 2021-11-25        |
-- |          6 | Kavya Nair    | 2000-01-15 | Female | 9779012345   | kavya.nair@email.com      | 3 Marine Drive, Kochi        | 2023-07-08        |
-- |          7 | Arjun Sharma  | 1988-04-27 | Male   | 9768901236   | arjun.sharma@email.com    | 56 Civil Lines, Jaipur       | 2022-09-15        |
-- |          8 | Deepika Verma | 1993-12-09 | Female | 9757890127   | deepika.verma@email.com   | 11 Sector 22, Chandigarh     | 2024-03-01        |
-- |          9 | Manish Gupta  | 1965-08-14 | Male   | 9746789018   | manish.gupta@email.com    | 9 Mall Road, Shimla          | 2021-05-30        |
-- |         10 | Anjali Singh  | 1998-06-23 | Female | 9735678909   | anjali.singh@email.com    | 14 Gandhi Nagar, Bhopal      | 2023-10-12        |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+

SELECT * FROM Doctors;
-- +-----------+------------------+---------------+--------------+------------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                        | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+------------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com    | Mon,Wed,Fri   |         1500.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com    | Tue,Thu,Sat   |         1800.00 |
-- |         3 | Dr. Anil Verma   | Dermatology   | 9933445566   | anil.verma@hospital.com      | Mon,Tue,Wed   |         1200.00 |
-- |         4 | Dr. Meena Pillai | Orthopedics   | 9944556677   | meena.pillai@hospital.com    | Wed,Thu,Fri   |         1400.00 |
-- |         5 | Dr. Suresh Nair  | Pediatrics    | 9955667788   | suresh.nair@hospital.com     | Mon,Wed,Sat   |         1000.00 |
-- |         6 | Dr. Lakshmi Rao  | Gynecology    | 9966778899   | lakshmi.rao@hospital.com     | Tue,Thu,Fri   |         1600.00 |
-- |         7 | Dr. Kiran Desai  | Oncology      | 9977889900   | kiran.desai@hospital.com     | Mon,Thu,Sat   |         2000.00 |
-- |         8 | Dr. Pooja Sharma | Dermatology   | 9988990011   | pooja.sharma@hospital.com    | Tue,Wed,Fri   |         1100.00 |
-- +-----------+------------------+---------------+--------------+------------------------------+---------------+-----------------+

SELECT * FROM Departments;
-- +---------------+-----------------+
-- | department_id | department_name |
-- +---------------+-----------------+
-- |             1 | Cardiology      |
-- |             2 | Neurology       |
-- |             3 | Dermatology     |
-- |             4 | Orthopedics     |
-- |             5 | Pediatrics      |
-- |             6 | Gynecology      |
-- |             7 | Oncology        |
-- +---------------+-----------------+

SELECT * FROM Doctor_Department;
-- +-----------+---------------+
-- | doctor_id | department_id |
-- +-----------+---------------+
-- |         1 |             1 |
-- |         2 |             2 |
-- |         3 |             3 |
-- |         4 |             4 |
-- |         5 |             5 |
-- |         6 |             6 |
-- |         7 |             7 |
-- |         8 |             3 |
-- +-----------+---------------+

SELECT * FROM Appointments;
-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |              1 |          1 |         1 | 2024-01-10       | Completed |
-- |              2 |          2 |         2 | 2024-01-15       | Completed |
-- |              3 |          3 |         3 | 2024-02-05       | Completed |
-- |              4 |          4 |         4 | 2024-02-20       | Scheduled |
-- |              5 |          5 |         5 | 2024-03-01       | Completed |
-- |              6 |          6 |         6 | 2024-03-10       | Cancelled |
-- |              7 |          7 |         7 | 2024-03-18       | Completed |
-- |              8 |          8 |         1 | 2024-03-25       | Scheduled |
-- |              9 |          9 |         2 | 2024-04-02       | Completed |
-- |             10 |         10 |         3 | 2024-04-10       | Scheduled |
-- |             11 |          1 |         5 | 2024-04-15       | Completed |
-- |             12 |          2 |         7 | 2024-04-20       | Completed |
-- |             13 |          3 |         1 | 2023-06-10       | Cancelled |
-- +----------------+------------+-----------+------------------+-----------+

SELECT * FROM Medical_Records;
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- | record_id | patient_id | doctor_id | diagnosis            | prescription          | treatment_date |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- |         1 |          1 |         1 | Hypertension         | Amlodipine 5mg        | 2024-01-10     |
-- |         2 |          2 |         2 | Migraine             | Sumatriptan 50mg      | 2024-01-15     |
-- |         3 |          3 |         3 | Eczema               | Hydrocortisone cream  | 2024-02-05     |
-- |         4 |          5 |         5 | Viral Fever          | Paracetamol 500mg     | 2024-03-01     |
-- |         5 |          7 |         7 | Lymphoma             | Chemotherapy Protocol | 2024-03-18     |
-- |         6 |          9 |         2 | Epilepsy             | Levetiracetam 500mg   | 2024-04-02     |
-- |         7 |          1 |         5 | Seasonal Allergy     | Cetirizine 10mg       | 2024-04-15     |
-- |         8 |          2 |         7 | Breast Cancer        | Tamoxifen 20mg        | 2024-04-20     |
-- |         9 |          3 |         1 | Chest Pain           | Aspirin 75mg          | 2023-06-10     |
-- |        10 |          4 |         4 | Knee Ligament Injury | Ibuprofen 400mg       | 2024-02-20     |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+

SELECT * FROM Billing;
-- +------------+------------+----------------+---------+----------------+--------------+
-- | invoice_id | patient_id | appointment_id | amount  | payment_status | payment_date |
-- +------------+------------+----------------+---------+----------------+--------------+
-- |          1 |          1 |              1 | 1500.00 | Paid           | 2024-01-10   |
-- |          2 |          2 |              2 | 1800.00 | Paid           | 2024-01-15   |
-- |          3 |          3 |              3 | 1200.00 | Paid           | 2024-02-05   |
-- |          4 |          4 |              4 | 1400.00 | Pending        | NULL         |
-- |          5 |          5 |              5 | 1000.00 | Paid           | 2024-03-01   |
-- |          6 |          6 |              6 |  800.00 | Cancelled      | NULL         |
-- |          7 |          7 |              7 | 2000.00 | Paid           | 2024-03-18   |
-- |          8 |          8 |              8 | 1500.00 | Pending        | NULL         |
-- |          9 |          9 |              9 | 1800.00 | Paid           | 2024-04-02   |
-- |         10 |         10 |             10 | 1200.00 | Pending        | NULL         |
-- |         11 |          1 |             11 | 1000.00 | Paid           | 2024-04-15   |
-- |         12 |          2 |             12 | 2000.00 | Paid           | 2024-04-20   |
-- |         13 |          3 |             13 |  600.00 | Cancelled      | NULL         |
-- +------------+------------+----------------+---------+----------------+--------------+


-- ============================================================
-- Queries to Perform
-- ============================================================

-- 1. CRUD Operations on all tables

-- -----------------------------------------------
-- Table 1: Patients
-- -----------------------------------------------

-- CREATE
INSERT INTO Patients VALUES (11, 'Riya Kapoor', '2002-04-11', 'Female', '9724567890', 'riya.kapoor@email.com', '5 Rose Garden, Pune', '2024-04-25');

-- READ
SELECT * FROM Patients;
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- | patient_id | name          | dob        | gender | phone_number | email                     | address                      | registration_date |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- |          1 | Aarav Shah    | 1990-03-12 | Male   | 9876543210   | aarav.shah@email.com      | 12 MG Road, Mumbai           | 2023-01-05        |
-- |          2 | Priya Mehta   | 1985-07-22 | Female | 9823456781   | priya.mehta@email.com     | 45 Park Street, Delhi        | 2023-02-14        |
-- |          3 | Rohan Patel   | 1978-11-03 | Male   | 9812345672   | rohan.patel@email.com     | 7 Lake View, Ahmedabad       | 2022-06-20        |
-- |          4 | Sneha Iyer    | 1995-05-18 | Female | 9801234563   | sneha.iyer@email.com      | 23 Anna Nagar, Chennai       | 2024-01-10        |
-- |          5 | Vikram Rao    | 1970-09-30 | Male   | 9790123454   | vikram.rao@email.com      | 8 Jubilee Hills, Hyderabad   | 2021-11-25        |
-- |          6 | Kavya Nair    | 2000-01-15 | Female | 9779012345   | kavya.nair@email.com      | 3 Marine Drive, Kochi        | 2023-07-08        |
-- |          7 | Arjun Sharma  | 1988-04-27 | Male   | 9768901236   | arjun.sharma@email.com    | 56 Civil Lines, Jaipur       | 2022-09-15        |
-- |          8 | Deepika Verma | 1993-12-09 | Female | 9757890127   | deepika.verma@email.com   | 11 Sector 22, Chandigarh     | 2024-03-01        |
-- |          9 | Manish Gupta  | 1965-08-14 | Male   | 9746789018   | manish.gupta@email.com    | 9 Mall Road, Shimla          | 2021-05-30        |
-- |         10 | Anjali Singh  | 1998-06-23 | Female | 9735678909   | anjali.singh@email.com    | 14 Gandhi Nagar, Bhopal      | 2023-10-12        |
-- |         11 | Riya Kapoor   | 2002-04-11 | Female | 9724567890   | riya.kapoor@email.com     | 5 Rose Garden, Pune          | 2024-04-25        |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+

-- UPDATE
UPDATE Patients SET address = '10 Baner Road, Pune' WHERE patient_id = 11;

SELECT * FROM Patients WHERE patient_id = 11;
-- +------------+-------------+------------+--------+--------------+-----------------------+---------------------+-------------------+
-- | patient_id | name        | dob        | gender | phone_number | email                 | address             | registration_date |
-- +------------+-------------+------------+--------+--------------+-----------------------+---------------------+-------------------+
-- |         11 | Riya Kapoor | 2002-04-11 | Female | 9724567890   | riya.kapoor@email.com | 10 Baner Road, Pune | 2024-04-25        |
-- +------------+-------------+------------+--------+--------------+-----------------------+---------------------+-------------------+

-- DELETE
DELETE FROM Patients WHERE patient_id = 11;

SELECT * FROM Patients;
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- | patient_id | name          | dob        | gender | phone_number | email                     | address                      | registration_date |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+
-- |          1 | Aarav Shah    | 1990-03-12 | Male   | 9876543210   | aarav.shah@email.com      | 12 MG Road, Mumbai           | 2023-01-05        |
-- |          2 | Priya Mehta   | 1985-07-22 | Female | 9823456781   | priya.mehta@email.com     | 45 Park Street, Delhi        | 2023-02-14        |
-- |          3 | Rohan Patel   | 1978-11-03 | Male   | 9812345672   | rohan.patel@email.com     | 7 Lake View, Ahmedabad       | 2022-06-20        |
-- |          4 | Sneha Iyer    | 1995-05-18 | Female | 9801234563   | sneha.iyer@email.com      | 23 Anna Nagar, Chennai       | 2024-01-10        |
-- |          5 | Vikram Rao    | 1970-09-30 | Male   | 9790123454   | vikram.rao@email.com      | 8 Jubilee Hills, Hyderabad   | 2021-11-25        |
-- |          6 | Kavya Nair    | 2000-01-15 | Female | 9779012345   | kavya.nair@email.com      | 3 Marine Drive, Kochi        | 2023-07-08        |
-- |          7 | Arjun Sharma  | 1988-04-27 | Male   | 9768901236   | arjun.sharma@email.com    | 56 Civil Lines, Jaipur       | 2022-09-15        |
-- |          8 | Deepika Verma | 1993-12-09 | Female | 9757890127   | deepika.verma@email.com   | 11 Sector 22, Chandigarh     | 2024-03-01        |
-- |          9 | Manish Gupta  | 1965-08-14 | Male   | 9746789018   | manish.gupta@email.com    | 9 Mall Road, Shimla          | 2021-05-30        |
-- |         10 | Anjali Singh  | 1998-06-23 | Female | 9735678909   | anjali.singh@email.com    | 14 Gandhi Nagar, Bhopal      | 2023-10-12        |
-- +------------+---------------+------------+--------+--------------+---------------------------+------------------------------+-------------------+


-- -----------------------------------------------
-- Table 2: Doctors
-- -----------------------------------------------

-- CREATE
INSERT INTO Doctors VALUES (9, 'Dr. Nikhil Bose', 'Endocrinology', '9713456789', 'nikhil.bose@hospital.com', 'Mon,Fri', 1300.00);

-- READ
SELECT * FROM Doctors;
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                     | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com | Mon,Wed,Fri   |         1500.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com | Tue,Thu,Sat   |         1800.00 |
-- |         3 | Dr. Anil Verma   | Dermatology   | 9933445566   | anil.verma@hospital.com   | Mon,Tue,Wed   |         1200.00 |
-- |         4 | Dr. Meena Pillai | Orthopedics   | 9944556677   | meena.pillai@hospital.com | Wed,Thu,Fri   |         1400.00 |
-- |         5 | Dr. Suresh Nair  | Pediatrics    | 9955667788   | suresh.nair@hospital.com  | Mon,Wed,Sat   |         1000.00 |
-- |         6 | Dr. Lakshmi Rao  | Gynecology    | 9966778899   | lakshmi.rao@hospital.com  | Tue,Thu,Fri   |         1600.00 |
-- |         7 | Dr. Kiran Desai  | Oncology      | 9977889900   | kiran.desai@hospital.com  | Mon,Thu,Sat   |         2000.00 |
-- |         8 | Dr. Pooja Sharma | Dermatology   | 9988990011   | pooja.sharma@hospital.com | Tue,Wed,Fri   |         1100.00 |
-- |         9 | Dr. Nikhil Bose  | Endocrinology | 9713456789   | nikhil.bose@hospital.com  | Mon,Fri       |         1300.00 |
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+

-- UPDATE
UPDATE Doctors SET consultation_fee = 1500.00 WHERE doctor_id = 9;

SELECT * FROM Doctors WHERE doctor_id = 9;
-- +-----------+-----------------+---------------+--------------+---------------------------+----------------+-----------------+
-- | doctor_id | name            | specialization| phone_number | email                     | available_days | consultation_fee|
-- +-----------+-----------------+---------------+--------------+---------------------------+----------------+-----------------+
-- |         9 | Dr. Nikhil Bose | Endocrinology | 9713456789   | nikhil.bose@hospital.com  | Mon,Fri        |         1500.00 |
-- +-----------+-----------------+---------------+--------------+---------------------------+----------------+-----------------+

-- DELETE
DELETE FROM Doctors WHERE doctor_id = 9;

SELECT * FROM Doctors;
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                     | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com | Mon,Wed,Fri   |         1500.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com | Tue,Thu,Sat   |         1800.00 |
-- |         3 | Dr. Anil Verma   | Dermatology   | 9933445566   | anil.verma@hospital.com   | Mon,Tue,Wed   |         1200.00 |
-- |         4 | Dr. Meena Pillai | Orthopedics   | 9944556677   | meena.pillai@hospital.com | Wed,Thu,Fri   |         1400.00 |
-- |         5 | Dr. Suresh Nair  | Pediatrics    | 9955667788   | suresh.nair@hospital.com  | Mon,Wed,Sat   |         1000.00 |
-- |         6 | Dr. Lakshmi Rao  | Gynecology    | 9966778899   | lakshmi.rao@hospital.com  | Tue,Thu,Fri   |         1600.00 |
-- |         7 | Dr. Kiran Desai  | Oncology      | 9977889900   | kiran.desai@hospital.com  | Mon,Thu,Sat   |         2000.00 |
-- |         8 | Dr. Pooja Sharma | Dermatology   | 9988990011   | pooja.sharma@hospital.com | Tue,Wed,Fri   |         1100.00 |
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+


-- -----------------------------------------------
-- Table 3: Departments
-- -----------------------------------------------

-- CREATE
INSERT INTO Departments VALUES (8, 'Radiology');

-- READ
SELECT * FROM Departments;
-- +---------------+-----------------+
-- | department_id | department_name |
-- +---------------+-----------------+
-- |             1 | Cardiology      |
-- |             2 | Neurology       |
-- |             3 | Dermatology     |
-- |             4 | Orthopedics     |
-- |             5 | Pediatrics      |
-- |             6 | Gynecology      |
-- |             7 | Oncology        |
-- |             8 | Radiology       |
-- +---------------+-----------------+

-- UPDATE
UPDATE Departments SET department_name = 'Nuclear Radiology' WHERE department_id = 8;

SELECT * FROM Departments WHERE department_id = 8;
-- +---------------+-------------------+
-- | department_id | department_name   |
-- +---------------+-------------------+
-- |             8 | Nuclear Radiology |
-- +---------------+-------------------+

-- DELETE
DELETE FROM Departments WHERE department_id = 8;

SELECT * FROM Departments;
-- +---------------+-----------------+
-- | department_id | department_name |
-- +---------------+-----------------+
-- |             1 | Cardiology      |
-- |             2 | Neurology       |
-- |             3 | Dermatology     |
-- |             4 | Orthopedics     |
-- |             5 | Pediatrics      |
-- |             6 | Gynecology      |
-- |             7 | Oncology        |
-- +---------------+-----------------+


-- -----------------------------------------------
-- Table 4: Appointments
-- -----------------------------------------------

-- CREATE
INSERT INTO Appointments VALUES (14, 6, 3, '2024-05-01', 'Scheduled');

-- READ
SELECT * FROM Appointments;
-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |              1 |          1 |         1 | 2024-01-10       | Completed |
-- |              2 |          2 |         2 | 2024-01-15       | Completed |
-- |              3 |          3 |         3 | 2024-02-05       | Completed |
-- |              4 |          4 |         4 | 2024-02-20       | Scheduled |
-- |              5 |          5 |         5 | 2024-03-01       | Completed |
-- |              6 |          6 |         6 | 2024-03-10       | Cancelled |
-- |              7 |          7 |         7 | 2024-03-18       | Completed |
-- |              8 |          8 |         1 | 2024-03-25       | Scheduled |
-- |              9 |          9 |         2 | 2024-04-02       | Completed |
-- |             10 |         10 |         3 | 2024-04-10       | Scheduled |
-- |             11 |          1 |         5 | 2024-04-15       | Completed |
-- |             12 |          2 |         7 | 2024-04-20       | Completed |
-- |             13 |          3 |         1 | 2023-06-10       | Cancelled |
-- |             14 |          6 |         3 | 2024-05-01       | Scheduled |
-- +----------------+------------+-----------+------------------+-----------+

-- UPDATE
UPDATE Appointments SET status = 'Completed' WHERE appointment_id = 14;

SELECT * FROM Appointments WHERE appointment_id = 14;
-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |             14 |          6 |         3 | 2024-05-01       | Completed |
-- +----------------+------------+-----------+------------------+-----------+

-- DELETE
DELETE FROM Appointments WHERE appointment_id = 14;

SELECT * FROM Appointments;
-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |              1 |          1 |         1 | 2024-01-10       | Completed |
-- |              2 |          2 |         2 | 2024-01-15       | Completed |
-- |              3 |          3 |         3 | 2024-02-05       | Completed |
-- |              4 |          4 |         4 | 2024-02-20       | Scheduled |
-- |              5 |          5 |         5 | 2024-03-01       | Completed |
-- |              6 |          6 |         6 | 2024-03-10       | Cancelled |
-- |              7 |          7 |         7 | 2024-03-18       | Completed |
-- |              8 |          8 |         1 | 2024-03-25       | Scheduled |
-- |              9 |          9 |         2 | 2024-04-02       | Completed |
-- |             10 |         10 |         3 | 2024-04-10       | Scheduled |
-- |             11 |          1 |         5 | 2024-04-15       | Completed |
-- |             12 |          2 |         7 | 2024-04-20       | Completed |
-- |             13 |          3 |         1 | 2023-06-10       | Cancelled |
-- +----------------+------------+-----------+------------------+-----------+


-- -----------------------------------------------
-- Table 5: Medical_Records
-- -----------------------------------------------

-- CREATE
INSERT INTO Medical_Records VALUES (11, 6, 6, 'PCOS', 'Metformin 500mg', '2024-05-05');

-- READ
SELECT * FROM Medical_Records;
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- | record_id | patient_id | doctor_id | diagnosis            | prescription          | treatment_date |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- |         1 |          1 |         1 | Hypertension         | Amlodipine 5mg        | 2024-01-10     |
-- |         2 |          2 |         2 | Migraine             | Sumatriptan 50mg      | 2024-01-15     |
-- |         3 |          3 |         3 | Eczema               | Hydrocortisone cream  | 2024-02-05     |
-- |         4 |          5 |         5 | Viral Fever          | Paracetamol 500mg     | 2024-03-01     |
-- |         5 |          7 |         7 | Lymphoma             | Chemotherapy Protocol | 2024-03-18     |
-- |         6 |          9 |         2 | Epilepsy             | Levetiracetam 500mg   | 2024-04-02     |
-- |         7 |          1 |         5 | Seasonal Allergy     | Cetirizine 10mg       | 2024-04-15     |
-- |         8 |          2 |         7 | Breast Cancer        | Tamoxifen 20mg        | 2024-04-20     |
-- |         9 |          3 |         1 | Chest Pain           | Aspirin 75mg          | 2023-06-10     |
-- |        10 |          4 |         4 | Knee Ligament Injury | Ibuprofen 400mg       | 2024-02-20     |
-- |        11 |          6 |         6 | PCOS                 | Metformin 500mg       | 2024-05-05     |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+

-- UPDATE
UPDATE Medical_Records SET prescription = 'Metformin 1000mg' WHERE record_id = 11;

SELECT * FROM Medical_Records WHERE record_id = 11;
-- +-----------+------------+-----------+-----------+------------------+----------------+
-- | record_id | patient_id | doctor_id | diagnosis | prescription     | treatment_date |
-- +-----------+------------+-----------+-----------+------------------+----------------+
-- |        11 |          6 |         6 | PCOS      | Metformin 1000mg | 2024-05-05     |
-- +-----------+------------+-----------+-----------+------------------+----------------+

-- DELETE
DELETE FROM Medical_Records WHERE record_id = 11;

SELECT * FROM Medical_Records;
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- | record_id | patient_id | doctor_id | diagnosis            | prescription          | treatment_date |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+
-- |         1 |          1 |         1 | Hypertension         | Amlodipine 5mg        | 2024-01-10     |
-- |         2 |          2 |         2 | Migraine             | Sumatriptan 50mg      | 2024-01-15     |
-- |         3 |          3 |         3 | Eczema               | Hydrocortisone cream  | 2024-02-05     |
-- |         4 |          5 |         5 | Viral Fever          | Paracetamol 500mg     | 2024-03-01     |
-- |         5 |          7 |         7 | Lymphoma             | Chemotherapy Protocol | 2024-03-18     |
-- |         6 |          9 |         2 | Epilepsy             | Levetiracetam 500mg   | 2024-04-02     |
-- |         7 |          1 |         5 | Seasonal Allergy     | Cetirizine 10mg       | 2024-04-15     |
-- |         8 |          2 |         7 | Breast Cancer        | Tamoxifen 20mg        | 2024-04-20     |
-- |         9 |          3 |         1 | Chest Pain           | Aspirin 75mg          | 2023-06-10     |
-- |        10 |          4 |         4 | Knee Ligament Injury | Ibuprofen 400mg       | 2024-02-20     |
-- +-----------+------------+-----------+----------------------+-----------------------+----------------+


-- -----------------------------------------------
-- Table 6: Billing
-- -----------------------------------------------

-- CREATE
INSERT INTO Billing VALUES (14, 6, 6, 900.00, 'Pending', NULL);

-- READ
SELECT * FROM Billing;
-- +------------+------------+----------------+---------+----------------+--------------+
-- | invoice_id | patient_id | appointment_id | amount  | payment_status | payment_date |
-- +------------+------------+----------------+---------+----------------+--------------+
-- |          1 |          1 |              1 | 1500.00 | Paid           | 2024-01-10   |
-- |          2 |          2 |              2 | 1800.00 | Paid           | 2024-01-15   |
-- |          3 |          3 |              3 | 1200.00 | Paid           | 2024-02-05   |
-- |          4 |          4 |              4 | 1400.00 | Pending        | NULL         |
-- |          5 |          5 |              5 | 1000.00 | Paid           | 2024-03-01   |
-- |          6 |          6 |              6 |  800.00 | Cancelled      | NULL         |
-- |          7 |          7 |              7 | 2000.00 | Paid           | 2024-03-18   |
-- |          8 |          8 |              8 | 1500.00 | Pending        | NULL         |
-- |          9 |          9 |              9 | 1800.00 | Paid           | 2024-04-02   |
-- |         10 |         10 |             10 | 1200.00 | Pending        | NULL         |
-- |         11 |          1 |             11 | 1000.00 | Paid           | 2024-04-15   |
-- |         12 |          2 |             12 | 2000.00 | Paid           | 2024-04-20   |
-- |         13 |          3 |             13 |  600.00 | Cancelled      | NULL         |
-- |         14 |          6 |              6 |  900.00 | Pending        | NULL         |
-- +------------+------------+----------------+---------+----------------+--------------+

-- UPDATE
UPDATE Billing SET payment_status = 'Paid', payment_date = '2024-05-10' WHERE invoice_id = 14;

SELECT * FROM Billing WHERE invoice_id = 14;
-- +------------+------------+----------------+--------+----------------+--------------+
-- | invoice_id | patient_id | appointment_id | amount | payment_status | payment_date |
-- +------------+------------+----------------+--------+----------------+--------------+
-- |         14 |          6 |              6 | 900.00 | Paid           | 2024-05-10   |
-- +------------+------------+----------------+--------+----------------+--------------+

-- DELETE
DELETE FROM Billing WHERE invoice_id = 14;

SELECT * FROM Billing;
-- +------------+------------+----------------+---------+----------------+--------------+
-- | invoice_id | patient_id | appointment_id | amount  | payment_status | payment_date |
-- +------------+------------+----------------+---------+----------------+--------------+
-- |          1 |          1 |              1 | 1500.00 | Paid           | 2024-01-10   |
-- |          2 |          2 |              2 | 1800.00 | Paid           | 2024-01-15   |
-- |          3 |          3 |              3 | 1200.00 | Paid           | 2024-02-05   |
-- |          4 |          4 |              4 | 1400.00 | Pending        | NULL         |
-- |          5 |          5 |              5 | 1000.00 | Paid           | 2024-03-01   |
-- |          6 |          6 |              6 |  800.00 | Cancelled      | NULL         |
-- |          7 |          7 |              7 | 2000.00 | Paid           | 2024-03-18   |
-- |          8 |          8 |              8 | 1500.00 | Pending        | NULL         |
-- |          9 |          9 |              9 | 1800.00 | Paid           | 2024-04-02   |
-- |         10 |         10 |             10 | 1200.00 | Pending        | NULL         |
-- |         11 |          1 |             11 | 1000.00 | Paid           | 2024-04-15   |
-- |         12 |          2 |             12 | 2000.00 | Paid           | 2024-04-20   |
-- |         13 |          3 |             13 |  600.00 | Cancelled      | NULL         |
-- +------------+------------+----------------+---------+----------------+--------------+


-- -----------------------------------------------
-- Table 7: Doctor_Department
-- -----------------------------------------------

-- CREATE
INSERT INTO Doctor_Department VALUES (5, 2);

-- READ
SELECT * FROM Doctor_Department;
-- +-----------+---------------+
-- | doctor_id | department_id |
-- +-----------+---------------+
-- |         1 |             1 |
-- |         2 |             2 |
-- |         3 |             3 |
-- |         4 |             4 |
-- |         5 |             5 |
-- |         6 |             6 |
-- |         7 |             7 |
-- |         8 |             3 |
-- |         5 |             2 |
-- +-----------+---------------+

-- UPDATE (mapping tables have no single PK, so we delete the old row and insert the corrected one)
DELETE FROM Doctor_Department WHERE doctor_id = 5 AND department_id = 2;
INSERT INTO Doctor_Department VALUES (5, 1);

SELECT * FROM Doctor_Department WHERE doctor_id = 5;
-- +-----------+---------------+
-- | doctor_id | department_id |
-- +-----------+---------------+
-- |         5 |             5 |
-- |         5 |             1 |
-- +-----------+---------------+

-- DELETE
DELETE FROM Doctor_Department WHERE doctor_id = 5 AND department_id = 1;

SELECT * FROM Doctor_Department;
-- +-----------+---------------+
-- | doctor_id | department_id |
-- +-----------+---------------+
-- |         1 |             1 |
-- |         2 |             2 |
-- |         3 |             3 |
-- |         4 |             4 |
-- |         5 |             5 |
-- |         6 |             6 |
-- |         7 |             7 |
-- |         8 |             3 |
-- +-----------+---------------+


-- ============================================================


-- 2. Find all patients registered in the last year.
SELECT *
FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- +------------+---------------+------------+--------+--------------+-------------------------+---------------------------+-------------------+
-- | patient_id | name          | dob        | gender | phone_number | email                   | address                   | registration_date |
-- +------------+---------------+------------+--------+--------------+-------------------------+---------------------------+-------------------+
-- |          4 | Sneha Iyer    | 1995-05-18 | Female | 9801234563   | sneha.iyer@email.com    | 23 Anna Nagar, Chennai    | 2024-01-10        |
-- |          8 | Deepika Verma | 1993-12-09 | Female | 9757890127   | deepika.verma@email.com | 11 Sector 22, Chandigarh  | 2024-03-01        |
-- +------------+---------------+------------+--------+--------------+-------------------------+---------------------------+-------------------+


-- 3. Get the top 5 highest-paying patients.
SELECT p.patient_id, p.name, SUM(b.amount) AS TotalPaid
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
WHERE b.payment_status = 'Paid'
GROUP BY p.patient_id, p.name
ORDER BY TotalPaid DESC
LIMIT 5;

-- +------------+--------------+-----------+
-- | patient_id | name         | TotalPaid |
-- +------------+--------------+-----------+
-- |          2 | Priya Mehta  |   3800.00 |
-- |          1 | Aarav Shah   |   2500.00 |
-- |          7 | Arjun Sharma |   2000.00 |
-- |          9 | Manish Gupta |   1800.00 |
-- |          5 | Vikram Rao   |   1000.00 |
-- +------------+--------------+-----------+


-- 4. Retrieve doctors who charge more than Rs.1,000 consultation fee.
SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                     | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com | Mon,Wed,Fri   |         1500.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com | Tue,Thu,Sat   |         1800.00 |
-- |         3 | Dr. Anil Verma   | Dermatology   | 9933445566   | anil.verma@hospital.com   | Mon,Tue,Wed   |         1200.00 |
-- |         4 | Dr. Meena Pillai | Orthopedics   | 9944556677   | meena.pillai@hospital.com | Wed,Thu,Fri   |         1400.00 |
-- |         6 | Dr. Lakshmi Rao  | Gynecology    | 9966778899   | lakshmi.rao@hospital.com  | Tue,Thu,Fri   |         1600.00 |
-- |         7 | Dr. Kiran Desai  | Oncology      | 9977889900   | kiran.desai@hospital.com  | Mon,Thu,Sat   |         2000.00 |
-- |         8 | Dr. Pooja Sharma | Dermatology   | 9988990011   | pooja.sharma@hospital.com | Tue,Wed,Fri   |         1100.00 |
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+


-- 5. Find appointments where status = 'Scheduled' AND doctor_id = 3.
SELECT *
FROM Appointments
WHERE status = 'Scheduled' AND doctor_id = 3;

-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |             10 |         10 |         3 | 2024-04-10       | Scheduled |
-- +----------------+------------+-----------+------------------+-----------+


-- 6. Retrieve doctors who specialize in Cardiology OR Neurology.
SELECT *
FROM Doctors
WHERE specialization = 'Cardiology' OR specialization = 'Neurology';

-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                     | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com | Mon,Wed,Fri   |         1500.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com | Tue,Thu,Sat   |         1800.00 |
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+


-- 7. Get patients who have NOT visited in the past year.
SELECT *
FROM Patients
WHERE patient_id NOT IN (
    SELECT DISTINCT patient_id
    FROM Appointments
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- +------------+------------+------------+--------+--------------+----------------------+------------------------+-------------------+
-- | patient_id | name       | dob        | gender | phone_number | email                | address                | registration_date |
-- +------------+------------+------------+--------+--------------+----------------------+------------------------+-------------------+
-- |          6 | Kavya Nair | 2000-01-15 | Female | 9779012345   | kavya.nair@email.com | 3 Marine Drive, Kochi  | 2023-07-08        |
-- +------------+------------+------------+--------+--------------+----------------------+------------------------+-------------------+


-- 8. List all doctors sorted by specialization.
SELECT *
FROM Doctors
ORDER BY specialization;

-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- | doctor_id | name             | specialization| phone_number | email                     | available_days| consultation_fee|
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology    | 9911223344   | ramesh.kumar@hospital.com | Mon,Wed,Fri   |         1500.00 |
-- |         3 | Dr. Anil Verma   | Dermatology   | 9933445566   | anil.verma@hospital.com   | Mon,Tue,Wed   |         1200.00 |
-- |         8 | Dr. Pooja Sharma | Dermatology   | 9988990011   | pooja.sharma@hospital.com | Tue,Wed,Fri   |         1100.00 |
-- |         6 | Dr. Lakshmi Rao  | Gynecology    | 9966778899   | lakshmi.rao@hospital.com  | Tue,Thu,Fri   |         1600.00 |
-- |         2 | Dr. Sunita Joshi | Neurology     | 9922334455   | sunita.joshi@hospital.com | Tue,Thu,Sat   |         1800.00 |
-- |         7 | Dr. Kiran Desai  | Oncology      | 9977889900   | kiran.desai@hospital.com  | Mon,Thu,Sat   |         2000.00 |
-- |         4 | Dr. Meena Pillai | Orthopedics   | 9944556677   | meena.pillai@hospital.com | Wed,Thu,Fri   |         1400.00 |
-- |         5 | Dr. Suresh Nair  | Pediatrics    | 9955667788   | suresh.nair@hospital.com  | Mon,Wed,Sat   |         1000.00 |
-- +-----------+------------------+---------------+--------------+---------------------------+---------------+-----------------+


-- 9. Display the number of patients assigned to each doctor.
SELECT d.doctor_id, d.name, COUNT(a.patient_id) AS TotalPatients
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
ORDER BY TotalPatients DESC;

-- +-----------+------------------+---------------+
-- | doctor_id | name             | TotalPatients |
-- +-----------+------------------+---------------+
-- |         1 | Dr. Ramesh Kumar |             3 |
-- |         2 | Dr. Sunita Joshi |             2 |
-- |         3 | Dr. Anil Verma   |             2 |
-- |         7 | Dr. Kiran Desai  |             2 |
-- |         4 | Dr. Meena Pillai |             1 |
-- |         5 | Dr. Suresh Nair  |             1 |
-- |         6 | Dr. Lakshmi Rao  |             1 |
-- |         8 | Dr. Pooja Sharma |             1 |
-- +-----------+------------------+---------------+


-- 10. Show total revenue generated per department.
SELECT dep.department_name, SUM(b.amount) AS TotalRevenue
FROM Billing b
JOIN Appointments a    ON b.appointment_id  = a.appointment_id
JOIN Doctor_Department dd ON a.doctor_id    = dd.doctor_id
JOIN Departments dep   ON dd.department_id  = dep.department_id
WHERE b.payment_status = 'Paid'
GROUP BY dep.department_name
ORDER BY TotalRevenue DESC;

-- +-----------------+--------------+
-- | department_name | TotalRevenue |
-- +-----------------+--------------+
-- | Oncology        |      4000.00 |
-- | Neurology       |      3600.00 |
-- | Cardiology      |      2500.00 |
-- | Pediatrics      |      2000.00 |
-- | Dermatology     |      1200.00 |
-- +-----------------+--------------+


-- 11. Find the total revenue collected.
SELECT SUM(amount) AS TotalRevenue
FROM Billing
WHERE payment_status = 'Paid';

-- +--------------+
-- | TotalRevenue |
-- +--------------+
-- |     13500.00 |
-- +--------------+


-- 12. Identify the most visited doctor.
SELECT d.doctor_id, d.name, COUNT(a.appointment_id) AS TotalVisits
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
ORDER BY TotalVisits DESC
LIMIT 1;

-- +-----------+------------------+-------------+
-- | doctor_id | name             | TotalVisits |
-- +-----------+------------------+-------------+
-- |         1 | Dr. Ramesh Kumar |           3 |
-- +-----------+------------------+-------------+


-- 13. Calculate the average consultation fee.
SELECT AVG(consultation_fee) AS AvgConsultationFee
FROM Doctors;

-- +--------------------+
-- | AvgConsultationFee |
-- +--------------------+
-- |           1387.500 |
-- +--------------------+


-- 14. INNER JOIN: Retrieve a list of doctors along with their department names.
SELECT d.doctor_id, d.name, dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd ON d.doctor_id     = dd.doctor_id
INNER JOIN Departments dep      ON dd.department_id = dep.department_id;

-- +-----------+------------------+-----------------+
-- | doctor_id | name             | department_name |
-- +-----------+------------------+-----------------+
-- |         1 | Dr. Ramesh Kumar | Cardiology      |
-- |         2 | Dr. Sunita Joshi | Neurology       |
-- |         3 | Dr. Anil Verma   | Dermatology     |
-- |         4 | Dr. Meena Pillai | Orthopedics     |
-- |         5 | Dr. Suresh Nair  | Pediatrics      |
-- |         6 | Dr. Lakshmi Rao  | Gynecology      |
-- |         7 | Dr. Kiran Desai  | Oncology        |
-- |         8 | Dr. Pooja Sharma | Dermatology     |
-- +-----------+------------------+-----------------+


-- 15. LEFT JOIN: Get all patients who have completed appointments.
SELECT p.patient_id, p.name, a.appointment_id, a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

-- +------------+--------------+----------------+-----------+
-- | patient_id | name         | appointment_id | status    |
-- +------------+--------------+----------------+-----------+
-- |          1 | Aarav Shah   |              1 | Completed |
-- |          1 | Aarav Shah   |             11 | Completed |
-- |          2 | Priya Mehta  |              2 | Completed |
-- |          2 | Priya Mehta  |             12 | Completed |
-- |          3 | Rohan Patel  |              3 | Completed |
-- |          5 | Vikram Rao   |              5 | Completed |
-- |          7 | Arjun Sharma |              7 | Completed |
-- |          9 | Manish Gupta |              9 | Completed |
-- +------------+--------------+----------------+-----------+


-- 16. RIGHT JOIN: Find appointments that have no payments.
SELECT a.appointment_id, a.patient_id, a.status, b.invoice_id
FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL;

-- (All appointments currently have billing entries — result will be empty.)
-- +----------------+------------+-----------+------------+
-- | appointment_id | patient_id | status    | invoice_id |
-- +----------------+------------+-----------+------------+
-- (empty)
-- +----------------+------------+-----------+------------+


-- 17. FULL OUTER JOIN (simulated): Show patients who have never booked an appointment.
SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- (All current patients have at least one appointment row — result will be empty.)
-- +------------+------+----------------+
-- | patient_id | name | appointment_id |
-- +------------+------+----------------+
-- (empty)
-- +------------+------+----------------+


-- 18. Subquery: Find doctors who have handled more than 2 patients.
SELECT doctor_id, name
FROM Doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Appointments
    GROUP BY doctor_id
    HAVING COUNT(DISTINCT patient_id) > 2
);

-- +-----------+------------------+
-- | doctor_id | name             |
-- +-----------+------------------+
-- |         1 | Dr. Ramesh Kumar |
-- +-----------+------------------+


-- 19. Identify the patient who has spent the most on treatments.
SELECT p.patient_id, p.name, SUM(b.amount) AS TotalSpent
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
GROUP BY p.patient_id, p.name
ORDER BY TotalSpent DESC
LIMIT 1;

-- +------------+-------------+------------+
-- | patient_id | name        | TotalSpent |
-- +------------+-------------+------------+
-- |          2 | Priya Mehta |    3800.00 |
-- +------------+-------------+------------+


-- 20. Get appointments where the doctor specializes in Dermatology.
SELECT a.*
FROM Appointments a
WHERE a.doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |              3 |          3 |         3 | 2024-02-05       | Completed |
-- |             10 |         10 |         3 | 2024-04-10       | Scheduled |
-- +----------------+------------+-----------+------------------+-----------+


-- 21. Extract the month from appointment_date to count visits per month.
SELECT MONTH(appointment_date)     AS VisitMonth,
       MONTHNAME(appointment_date) AS MonthName,
       COUNT(*)                    AS TotalVisits
FROM Appointments
GROUP BY MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY VisitMonth;

-- +------------+-----------+-------------+
-- | VisitMonth | MonthName | TotalVisits |
-- +------------+-----------+-------------+
-- |          1 | January   |           2 |
-- |          2 | February  |           2 |
-- |          3 | March     |           3 |
-- |          4 | April     |           4 |
-- |          6 | June      |           1 |
-- +------------+-----------+-------------+


-- 22. Format treatment_date as DD-MM-YYYY.
SELECT record_id, patient_id,
       DATE_FORMAT(treatment_date, '%d-%m-%Y') AS FormattedDate
FROM Medical_Records;

-- +-----------+------------+---------------+
-- | record_id | patient_id | FormattedDate |
-- +-----------+------------+---------------+
-- |         1 |          1 | 10-01-2024    |
-- |         2 |          2 | 15-01-2024    |
-- |         3 |          3 | 05-02-2024    |
-- |         4 |          5 | 01-03-2024    |
-- |         5 |          7 | 18-03-2024    |
-- |         6 |          9 | 02-04-2024    |
-- |         7 |          1 | 15-04-2024    |
-- |         8 |          2 | 20-04-2024    |
-- |         9 |          3 | 10-06-2023    |
-- |        10 |          4 | 20-02-2024    |
-- +-----------+------------+---------------+


-- 23. Convert all patient names to uppercase.
SELECT patient_id, UPPER(name) AS PatientName
FROM Patients;

-- +------------+----------------+
-- | patient_id | PatientName    |
-- +------------+----------------+
-- |          1 | AARAV SHAH     |
-- |          2 | PRIYA MEHTA    |
-- |          3 | ROHAN PATEL    |
-- |          4 | SNEHA IYER     |
-- |          5 | VIKRAM RAO     |
-- |          6 | KAVYA NAIR     |
-- |          7 | ARJUN SHARMA   |
-- |          8 | DEEPIKA VERMA  |
-- |          9 | MANISH GUPTA   |
-- |         10 | ANJALI SINGH   |
-- +------------+----------------+


-- 24. Trim whitespace from doctor names.
SELECT doctor_id, TRIM(name) AS DoctorName
FROM Doctors;

-- +-----------+------------------+
-- | doctor_id | DoctorName       |
-- +-----------+------------------+
-- |         1 | Dr. Ramesh Kumar |
-- |         2 | Dr. Sunita Joshi |
-- |         3 | Dr. Anil Verma   |
-- |         4 | Dr. Meena Pillai |
-- |         5 | Dr. Suresh Nair  |
-- |         6 | Dr. Lakshmi Rao  |
-- |         7 | Dr. Kiran Desai  |
-- |         8 | Dr. Pooja Sharma |
-- +-----------+------------------+


-- 25. Replace missing phone numbers with "Not Available".
SELECT patient_id, name,
       IFNULL(phone_number, 'Not Available') AS PhoneNumber
FROM Patients;

-- +------------+---------------+--------------+
-- | patient_id | name          | PhoneNumber  |
-- +------------+---------------+--------------+
-- |          1 | Aarav Shah    | 9876543210   |
-- |          2 | Priya Mehta   | 9823456781   |
-- |          3 | Rohan Patel   | 9812345672   |
-- |          4 | Sneha Iyer    | 9801234563   |
-- |          5 | Vikram Rao    | 9790123454   |
-- |          6 | Kavya Nair    | 9779012345   |
-- |          7 | Arjun Sharma  | 9768901236   |
-- |          8 | Deepika Verma | 9757890127   |
-- |          9 | Manish Gupta  | 9746789018   |
-- |         10 | Anjali Singh  | 9735678909   |
-- +------------+---------------+--------------+


-- 26. Rank doctors based on the number of patients they have treated (Window Function).
SELECT d.doctor_id, d.name,
       COUNT(DISTINCT a.patient_id)                                    AS TotalPatients,
       RANK() OVER (ORDER BY COUNT(DISTINCT a.patient_id) DESC)        AS DoctorRank
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;

-- +-----------+------------------+---------------+------------+
-- | doctor_id | name             | TotalPatients | DoctorRank |
-- +-----------+------------------+---------------+------------+
-- |         1 | Dr. Ramesh Kumar |             3 |          1 |
-- |         2 | Dr. Sunita Joshi |             2 |          2 |
-- |         3 | Dr. Anil Verma   |             2 |          2 |
-- |         7 | Dr. Kiran Desai  |             2 |          2 |
-- |         4 | Dr. Meena Pillai |             1 |          5 |
-- |         5 | Dr. Suresh Nair  |             1 |          5 |
-- |         6 | Dr. Lakshmi Rao  |             1 |          5 |
-- |         8 | Dr. Pooja Sharma |             1 |          5 |
-- +-----------+------------------+---------------+------------+


-- 27. Show the cumulative revenue per month (Window Function).
SELECT MONTHNAME(payment_date)                                       AS Month,
       SUM(amount)                                                   AS MonthlyRevenue,
       SUM(SUM(amount)) OVER (ORDER BY MONTH(payment_date))         AS CumulativeRevenue
FROM Billing
WHERE payment_status = 'Paid'
GROUP BY MONTH(payment_date), MONTHNAME(payment_date)
ORDER BY MONTH(payment_date);

-- +---------+----------------+------------------+
-- | Month   | MonthlyRevenue | CumulativeRevenue |
-- +---------+----------------+------------------+
-- | January |       3300.00  |          3300.00 |
-- | February|       1200.00  |          4500.00 |
-- | March   |       3000.00  |          7500.00 |
-- | April   |       3800.00  |         11300.00 |
-- +---------+----------------+------------------+


-- 28. Display the running total of appointments made (Window Function).
SELECT appointment_id,
       patient_id,
       appointment_date,
       COUNT(appointment_id) OVER (ORDER BY appointment_id) AS RunningTotal
FROM Appointments;

-- +----------------+------------+------------------+--------------+
-- | appointment_id | patient_id | appointment_date | RunningTotal |
-- +----------------+------------+------------------+--------------+
-- |              1 |          1 | 2024-01-10       |            1 |
-- |              2 |          2 | 2024-01-15       |            2 |
-- |              3 |          3 | 2024-02-05       |            3 |
-- |              4 |          4 | 2024-02-20       |            4 |
-- |              5 |          5 | 2024-03-01       |            5 |
-- |              6 |          6 | 2024-03-10       |            6 |
-- |              7 |          7 | 2024-03-18       |            7 |
-- |              8 |          8 | 2024-03-25       |            8 |
-- |              9 |          9 | 2024-04-02       |            9 |
-- |             10 |         10 | 2024-04-10       |           10 |
-- |             11 |          1 | 2024-04-15       |           11 |
-- |             12 |          2 | 2024-04-20       |           12 |
-- |             13 |          3 | 2023-06-10       |           13 |
-- +----------------+------------+------------------+--------------+


-- 29. CASE: Assign a Patient_Risk_Level based on number of medical records.
SELECT p.patient_id, p.name,
       COUNT(mr.record_id) AS RecordCount,
CASE
    WHEN COUNT(mr.record_id) > 5  THEN 'High'
    WHEN COUNT(mr.record_id) >= 3 THEN 'Medium'
    ELSE 'Low'
END AS Patient_Risk_Level
FROM Patients p
LEFT JOIN Medical_Records mr ON p.patient_id = mr.patient_id
GROUP BY p.patient_id, p.name;

-- +------------+---------------+-------------+--------------------+
-- | patient_id | name          | RecordCount | Patient_Risk_Level |
-- +------------+---------------+-------------+--------------------+
-- |          1 | Aarav Shah    |           2 | Low                |
-- |          2 | Priya Mehta   |           2 | Low                |
-- |          3 | Rohan Patel   |           2 | Low                |
-- |          4 | Sneha Iyer    |           1 | Low                |
-- |          5 | Vikram Rao    |           1 | Low                |
-- |          6 | Kavya Nair    |           0 | Low                |
-- |          7 | Arjun Sharma  |           1 | Low                |
-- |          8 | Deepika Verma |           0 | Low                |
-- |          9 | Manish Gupta  |           1 | Low                |
-- |         10 | Anjali Singh  |           0 | Low                |
-- +------------+---------------+-------------+--------------------+


-- 30. CASE: Categorize doctors as Senior, Mid-Level, or Junior by consultation fee.
SELECT doctor_id, name, consultation_fee,
CASE
    WHEN consultation_fee >= 1800 THEN 'Senior'
    WHEN consultation_fee >= 1200 THEN 'Mid-Level'
    ELSE 'Junior'
END AS DoctorCategory
FROM Doctors;

-- +-----------+------------------+-----------------+----------------+
-- | doctor_id | name             | consultation_fee| DoctorCategory |
-- +-----------+------------------+-----------------+----------------+
-- |         1 | Dr. Ramesh Kumar |         1500.00 | Mid-Level      |
-- |         2 | Dr. Sunita Joshi |         1800.00 | Senior         |
-- |         3 | Dr. Anil Verma   |         1200.00 | Mid-Level      |
-- |         4 | Dr. Meena Pillai |         1400.00 | Mid-Level      |
-- |         5 | Dr. Suresh Nair  |         1000.00 | Junior         |
-- |         6 | Dr. Lakshmi Rao  |         1600.00 | Mid-Level      |
-- |         7 | Dr. Kiran Desai  |         2000.00 | Senior         |
-- |         8 | Dr. Pooja Sharma |         1100.00 | Junior         |
-- +-----------+------------------+-----------------+----------------+


-- 31. Delete cancelled appointments older than 6 months.
--     Step 1: Remove related billing rows first to satisfy the foreign key constraint.
DELETE FROM Billing
WHERE appointment_id IN (
    SELECT appointment_id
    FROM Appointments
    WHERE status = 'Cancelled'
      AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
);

--     Step 2: Now safely delete the cancelled appointments.
DELETE FROM Appointments
WHERE status = 'Cancelled'
  AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- (appointment_id 13 dated 2023-06-10 and its billing row invoice_id 13 are both deleted.)
SELECT * FROM Appointments WHERE status = 'Cancelled';
-- +----------------+------------+-----------+------------------+-----------+
-- | appointment_id | patient_id | doctor_id | appointment_date | status    |
-- +----------------+------------+-----------+------------------+-----------+
-- |              6 |          6 |         6 | 2024-03-10       | Cancelled |
-- +----------------+------------+-----------+------------------+-----------+
