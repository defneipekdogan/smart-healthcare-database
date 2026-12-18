-- Excerpt. Requires the Patient, Doctor and Hospital tables.
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patient(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctor(DoctorID),
    HospitalID INT NOT NULL REFERENCES Hospital(HospitalID),
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Scheduled', 'Completed',
'Cancelled', 'No-show')),
    Reason VARCHAR(255),
    UNIQUE (PatientID, AppointmentDate, AppointmentTime),
    UNIQUE (DoctorID, AppointmentDate, AppointmentTime)
);
