CREATE INDEX idx_appointment_date ON Appointment(AppointmentDate);
CREATE INDEX idx_appointment_doctor ON Appointment(DoctorID);
CREATE INDEX idx_appointment_patient ON Appointment(PatientID);
CREATE INDEX idx_billing_date ON Billing(BillingDate);
CREATE INDEX idx_labresult_date ON LabResult(ResultDate);
CREATE INDEX idx_patient_hash ON Patient USING HASH (PatientID);
CREATE INDEX idx_doctor_hash ON Doctor USING HASH (DoctorID);
CREATE INDEX idx_insurance_policy_hash ON Insurance USING HASH
(PolicyNumber);
