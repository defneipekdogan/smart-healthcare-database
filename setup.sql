-- Smart Healthcare | PostgreSQL coursework demo
-- Run once in a new, empty database. All sample identities are fictional.
BEGIN;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    PasswordHash VARCHAR(255) NOT NULL,
    UserRole VARCHAR(20) NOT NULL CHECK (UserRole IN ('Patient', 'Doctor', 'Admin'))
);

CREATE TABLE Hospital (
    HospitalID INT PRIMARY KEY,
    HospitalName VARCHAR(100) NOT NULL,
    Street VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    Phone VARCHAR(20)
);

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    HospitalID INT NOT NULL REFERENCES Hospital(HospitalID),
    DepartmentName VARCHAR(100) NOT NULL,
    FloorNumber INT
);

CREATE TABLE Specialty (
    SpecialtyID INT PRIMARY KEY,
    SpecialtyName VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    UserID INT UNIQUE NOT NULL REFERENCES Users(UserID),
    BirthDate DATE NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Female', 'Male', 'Other')),
    BloodType VARCHAR(5) CHECK (BloodType IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    Street VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    EmergencyContactName VARCHAR(100),
    EmergencyContactPhone VARCHAR(20)
);

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    UserID INT UNIQUE NOT NULL REFERENCES Users(UserID),
    SpecialtyID INT NOT NULL REFERENCES Specialty(SpecialtyID),
    DepartmentID INT NOT NULL REFERENCES Department(DepartmentID),
    LicenseNumber VARCHAR(50) UNIQUE NOT NULL,
    YearsOfExperience INT CHECK (YearsOfExperience >= 0)
);

CREATE TABLE Admin (
    AdminID INT PRIMARY KEY,
    UserID INT UNIQUE NOT NULL REFERENCES Users(UserID),
    AdminLevel VARCHAR(30) NOT NULL
);

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctor(DoctorID),
    HospitalID INT NOT NULL REFERENCES Hospital(HospitalID),
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled', 'No-show')),
    Reason VARCHAR(255),
    UNIQUE (PatientID, AppointmentDate, AppointmentTime),
    UNIQUE (DoctorID, AppointmentDate, AppointmentTime)
);

CREATE TABLE MedicalRecord (
    RecordID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctor(DoctorID),
    AppointmentID INT UNIQUE NOT NULL REFERENCES Appointment(AppointmentID),
    Diagnosis VARCHAR(150),
    TreatmentNotes TEXT,
    RecordDate DATE NOT NULL
);

CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    AppointmentID INT NOT NULL REFERENCES Appointment(AppointmentID),
    PrescriptionDate DATE NOT NULL,
    Instructions TEXT
);

CREATE TABLE Medicine (
    MedicineID INT PRIMARY KEY,
    MedicineName VARCHAR(100) NOT NULL,
    DosageForm VARCHAR(50),
    Manufacturer VARCHAR(100)
);

CREATE TABLE PrescriptionMedicine (
    PrescriptionID INT NOT NULL REFERENCES Prescription(PrescriptionID),
    MedicineID INT NOT NULL REFERENCES Medicine(MedicineID),
    Dosage VARCHAR(50) NOT NULL,
    Frequency VARCHAR(100),
    Duration VARCHAR(50),
    PRIMARY KEY (PrescriptionID, MedicineID)
);

CREATE TABLE LabTest (
    LabTestID INT PRIMARY KEY,
    TestName VARCHAR(100) NOT NULL,
    TestDescription TEXT,
    NormalRange VARCHAR(100)
);

CREATE TABLE LabResult (
    LabResultID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctor(DoctorID),
    AppointmentID INT REFERENCES Appointment(AppointmentID),
    LabTestID INT NOT NULL REFERENCES LabTest(LabTestID),
    ResultValue VARCHAR(100),
    ResultDate DATE NOT NULL,
    ResultStatus VARCHAR(20) CHECK (ResultStatus IN ('Normal', 'Abnormal', 'Critical'))
);

CREATE TABLE Insurance (
    InsuranceID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    ProviderName VARCHAR(100) NOT NULL,
    PolicyNumber VARCHAR(50) UNIQUE NOT NULL,
    CoverageType VARCHAR(50),
    ExpirationDate DATE
);

CREATE TABLE Billing (
    BillingID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    AppointmentID INT NOT NULL REFERENCES Appointment(AppointmentID),
    InsuranceID INT REFERENCES Insurance(InsuranceID),
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    PaidAmount DECIMAL(10,2) DEFAULT 0 CHECK (PaidAmount >= 0),
    BillingDate DATE NOT NULL,
    PaymentStatus VARCHAR(30) NOT NULL CHECK (PaymentStatus IN ('Paid', 'Unpaid', 'Partially Paid'))
);

CREATE TABLE PatientPhone (
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    PhoneNumber VARCHAR(20) NOT NULL,
    PRIMARY KEY (PatientID, PhoneNumber)
);

CREATE TABLE DoctorPhone (
    DoctorID INT NOT NULL REFERENCES Doctor(DoctorID),
    PhoneNumber VARCHAR(20) NOT NULL,
    PRIMARY KEY (DoctorID, PhoneNumber)
);

INSERT INTO Users VALUES
(1, 'Demo', 'User1', 'user1@example.com', '555-1001', 'hash001', 'Patient'),
(2, 'Demo', 'User2', 'user2@example.com', '555-1002', 'hash002', 'Patient'),
(3, 'Demo', 'User3', 'user3@example.com', '555-1003', 'hash003', 'Patient'),
(4, 'Demo', 'User4', 'user4@example.com', '555-1004', 'hash004', 'Patient'),
(5, 'Demo', 'User5', 'user5@example.com', '555-1005', 'hash005', 'Patient'),
(6, 'Demo', 'User6', 'user6@example.com', '555-2001', 'hash006', 'Doctor'),
(7, 'Demo', 'User7', 'user7@example.com', '555-2002', 'hash007', 'Doctor'),
(8, 'Demo', 'User8', 'user8@example.com', '555-2003', 'hash008', 'Doctor'),
(9, 'Demo', 'User9', 'user9@example.com', '555-3001', 'hash009', 'Admin'),
(10, 'Demo', 'User10', 'user10@example.com', '555-3002', 'hash010', 'Admin');

INSERT INTO Hospital VALUES
(1, 'Central City Hospital', 'Main Street 10', 'Istanbul', 'Turkey', '000-0000'),
(2, 'North Medical Center', 'Health Avenue 22', 'Istanbul', 'Turkey', '000-0000');

INSERT INTO Department VALUES
(1, 1, 'Cardiology', 2), (2, 1, 'Neurology', 3),
(3, 2, 'Dermatology', 1), (4, 2, 'Pediatrics', 4);

INSERT INTO Specialty VALUES
(1, 'Cardiology'), (2, 'Neurology'), (3, 'Dermatology'), (4, 'Pediatrics');

INSERT INTO Patient VALUES
(1, 1, '1998-04-12', 'Female', 'A+', 'Street 1', 'Istanbul', 'Turkey', 'Demo Contact 1', '555-9001'),
(2, 2, '1985-09-21', 'Male', 'B+', 'Street 2', 'Istanbul', 'Turkey', 'Demo Contact 2', '555-9002'),
(3, 3, '2001-01-08', 'Female', 'O-', 'Street 3', 'Istanbul', 'Turkey', 'Demo Contact 3', '555-9003'),
(4, 4, '1976-11-30', 'Male', 'AB+', 'Street 4', 'Istanbul', 'Turkey', 'Demo Contact 4', '555-9004'),
(5, 5, '1992-07-19', 'Female', 'O+', 'Street 5', 'Istanbul', 'Turkey', 'Demo Contact 5', '555-9005');

INSERT INTO Doctor VALUES
(1, 6, 1, 1, 'LIC-1001', 12),
(2, 7, 2, 2, 'LIC-1002', 9),
(3, 8, 3, 3, 'LIC-1003', 6);

INSERT INTO Admin VALUES (1, 9, 'Senior'), (2, 10, 'Junior');

INSERT INTO Appointment VALUES
(1, 1, 1, 1, '2026-05-20', '09:00', 'Completed', 'Chest pain'),
(2, 2, 2, 1, '2026-05-21', '10:00', 'Completed', 'Headache'),
(3, 3, 3, 2, '2026-05-22', '11:00', 'Scheduled', 'Skin rash'),
(4, 4, 1, 1, '2026-05-23', '13:00', 'Cancelled', 'Heart checkup'),
(5, 5, 2, 1, '2026-05-24', '14:00', 'Completed', 'Dizziness'),
(6, 1, 3, 2, '2026-05-25', '15:00', 'Scheduled', 'Allergy symptoms');

INSERT INTO MedicalRecord VALUES
(1, 1, 1, 1, 'Hypertension', 'Patient advised to reduce salt intake.', '2026-05-20'),
(2, 2, 2, 2, 'Migraine', 'Pain relief medication prescribed.', '2026-05-21'),
(3, 5, 2, 5, 'Vertigo', 'Further neurological examination recommended.', '2026-05-24');

INSERT INTO Prescription VALUES
(1, 1, '2026-05-20', 'Take medicines after meals.'),
(2, 2, '2026-05-21', 'Use medication when headache starts.'),
(3, 5, '2026-05-24', 'Take medicine once daily.');

INSERT INTO Medicine VALUES
(1, 'Paracetamol', 'Tablet', 'ABC Pharma'),
(2, 'Amoxicillin', 'Capsule', 'HealthMed'),
(3, 'Amlodipine', 'Tablet', 'CardioLife'),
(4, 'Cetirizine', 'Tablet', 'AllergyCare');

INSERT INTO PrescriptionMedicine VALUES
(1, 3, '5mg', 'Once a day', '30 days'),
(2, 1, '500mg', 'Twice a day', '5 days'),
(3, 1, '500mg', 'Once a day', '3 days'),
(3, 4, '10mg', 'Once a day', '7 days');

INSERT INTO LabTest VALUES
(1, 'Blood Test', 'General blood analysis', 'Normal WBC and RBC range'),
(2, 'Cholesterol Test', 'Measures cholesterol level', 'Below 200 mg/dL'),
(3, 'Glucose Test', 'Measures blood glucose level', '70-100 mg/dL');

INSERT INTO LabResult VALUES
(1, 1, 1, 1, 2, '220 mg/dL', '2026-05-20', 'Abnormal'),
(2, 2, 2, 2, 1, 'Normal', '2026-05-21', 'Normal'),
(3, 5, 2, 5, 3, '95 mg/dL', '2026-05-24', 'Normal');

INSERT INTO Insurance VALUES
(1, 1, 'Allianz', 'POL-1001', 'Full Coverage', '2027-01-01'),
(2, 2, 'AXA', 'POL-1002', 'Partial Coverage', '2026-12-31'),
(3, 5, 'Anadolu Sigorta', 'POL-1003', 'Full Coverage', '2027-06-30');

INSERT INTO Billing VALUES
(1, 1, 1, 1, 1500.00, 1500.00, '2026-05-20', 'Paid'),
(2, 2, 2, 2, 1200.00, 600.00, '2026-05-21', 'Partially Paid'),
(3, 5, 5, 3, 1800.00, 0.00, '2026-05-24', 'Unpaid');

INSERT INTO PatientPhone VALUES
(1, '555-1001'), (1, '555-1111'), (2, '555-1002'),
(3, '555-1003'), (4, '555-1004'), (5, '555-1005');

INSERT INTO DoctorPhone VALUES
(1, '555-2001'), (1, '555-2111'), (2, '555-2002'), (3, '555-2003');

ALTER TABLE Appointment ADD COLUMN CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE Billing ADD CONSTRAINT chk_paid_not_greater_total CHECK (PaidAmount <= TotalAmount);
ALTER TABLE Hospital ADD COLUMN Email VARCHAR(100);
ALTER TABLE Patient ADD COLUMN EmergencyContactRelation VARCHAR(50);

CREATE INDEX idx_appointment_date ON Appointment(AppointmentDate);
CREATE INDEX idx_appointment_doctor ON Appointment(DoctorID);
CREATE INDEX idx_appointment_patient ON Appointment(PatientID);
CREATE INDEX idx_billing_date ON Billing(BillingDate);
CREATE INDEX idx_labresult_date ON LabResult(ResultDate);
CREATE INDEX idx_patient_hash ON Patient USING HASH (PatientID);
CREATE INDEX idx_doctor_hash ON Doctor USING HASH (DoctorID);
CREATE INDEX idx_insurance_policy_hash ON Insurance USING HASH (PolicyNumber);

COMMIT;
