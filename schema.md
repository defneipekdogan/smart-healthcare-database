# Relational model

PK denotes a primary key and FK a foreign key.

- **Users** (UserID PK, FirstName, LastName, Email UNIQUE, Phone, PasswordHash, UserRole)
- **Patient** (PatientID PK, UserID FK, BirthDate, Gender, BloodType, Street, City, Country, EmergencyContactName, EmergencyContactPhone)
- **Doctor** (DoctorID PK, UserID FK, SpecialtyID FK, DepartmentID FK, LicenseNumber UNIQUE, YearsOfExperience)
- **Admin** (AdminID PK, UserID FK, AdminLevel)
- **Hospital** (HospitalID PK, HospitalName, Street, City, Country, Phone)
- **Department** (DepartmentID PK, HospitalID FK, DepartmentName, FloorNumber)
- **Specialty** (SpecialtyID PK, SpecialtyName)
- **Appointment** (AppointmentID PK, PatientID FK, DoctorID FK, HospitalID FK, AppointmentDate, AppointmentTime, Status, Reason)
- **MedicalRecord** (RecordID PK, PatientID FK, DoctorID FK, AppointmentID FK, Diagnosis, TreatmentNotes, RecordDate)
- **Prescription** (PrescriptionID PK, AppointmentID FK, PrescriptionDate, Instructions)
- **Medicine** (MedicineID PK, MedicineName, DosageForm, Manufacturer)
- **PrescriptionMedicine** (PrescriptionID FK, MedicineID FK, Dosage, Frequency, Duration, PK(PrescriptionID, MedicineID))
- **LabTest** (LabTestID PK, TestName, TestDescription, NormalRange)
- **LabResult** (LabResultID PK, PatientID FK, DoctorID FK, AppointmentID FK, LabTestID FK, ResultValue, ResultDate, ResultStatus)
- **Insurance** (InsuranceID PK, PatientID FK, ProviderName, PolicyNumber UNIQUE, CoverageType, ExpirationDate)
- **Billing** (BillingID PK, PatientID FK, AppointmentID FK, InsuranceID FK, TotalAmount, PaidAmount, BillingDate, PaymentStatus)
- **PatientPhone** (PatientID FK, PhoneNumber, PK(PatientID, PhoneNumber))
- **DoctorPhone** (DoctorID FK, PhoneNumber, PK(DoctorID, PhoneNumber))
