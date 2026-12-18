-- Query 1 | List all appointments with patient and doctor names
SELECT a.AppointmentID, pu.FirstName || ' ' || pu.LastName AS PatientName,
       du.FirstName || ' ' || du.LastName AS DoctorName, h.HospitalName,
       a.AppointmentDate, a.AppointmentTime, a.Status
FROM Appointment a
JOIN Patient p ON a.PatientID = p.PatientID
JOIN Users pu ON p.UserID = pu.UserID
JOIN Doctor d ON a.DoctorID = d.DoctorID
JOIN Users du ON d.UserID = du.UserID
JOIN Hospital h ON a.HospitalID = h.HospitalID;

-- Query 2 | List patients with no appointments
SELECT p.PatientID, u.FirstName || ' ' || u.LastName AS PatientName, u.Email
FROM Patient p
JOIN Users u ON p.UserID = u.UserID
LEFT JOIN Appointment a ON p.PatientID = a.PatientID
WHERE a.AppointmentID IS NULL;

-- Query 3 | Find doctors with more than one appointment
SELECT d.DoctorID, u.FirstName || ' ' || u.LastName AS DoctorName,
       COUNT(a.AppointmentID) AS AppointmentCount
FROM Doctor d
JOIN Users u ON d.UserID = u.UserID
JOIN Appointment a ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorID, u.FirstName, u.LastName
HAVING COUNT(a.AppointmentID) > 1;

-- Query 4 | Count appointments by status
SELECT Status, COUNT(*) AS TotalAppointments
FROM Appointment
GROUP BY Status
ORDER BY TotalAppointments DESC;

-- Query 5 | Find the most common diagnosis
SELECT Diagnosis, COUNT(*) AS DiagnosisCount
FROM MedicalRecord
GROUP BY Diagnosis
ORDER BY DiagnosisCount DESC
LIMIT 1;

-- Query 6 | List abnormal or critical lab results
SELECT lr.LabResultID, u.FirstName || ' ' || u.LastName AS PatientName,
       lt.TestName, lr.ResultValue, lr.ResultStatus, lr.ResultDate
FROM LabResult lr
JOIN Patient p ON lr.PatientID = p.PatientID
JOIN Users u ON p.UserID = u.UserID
JOIN LabTest lt ON lr.LabTestID = lt.LabTestID
WHERE lr.ResultStatus IN ('Abnormal', 'Critical');

-- Query 7 | Calculate total billing amount for each patient
SELECT p.PatientID, u.FirstName || ' ' || u.LastName AS PatientName,
       SUM(b.TotalAmount) AS TotalBilled, SUM(b.PaidAmount) AS TotalPaid,
       SUM(b.TotalAmount - b.PaidAmount) AS RemainingBalance
FROM Patient p
JOIN Users u ON p.UserID = u.UserID
JOIN Billing b ON p.PatientID = b.PatientID
GROUP BY p.PatientID, u.FirstName, u.LastName;

-- Query 8 | Find bills above average amount
SELECT b.BillingID, u.FirstName || ' ' || u.LastName AS PatientName,
       b.TotalAmount, b.PaymentStatus
FROM Billing b
JOIN Patient p ON b.PatientID = p.PatientID
JOIN Users u ON p.UserID = u.UserID
WHERE b.TotalAmount > (SELECT AVG(TotalAmount) FROM Billing);

-- Query 9 | List medicines prescribed more than once
SELECT m.MedicineID, m.MedicineName, COUNT(pm.PrescriptionID) AS
PrescriptionCount
FROM Medicine m
JOIN PrescriptionMedicine pm ON m.MedicineID = pm.MedicineID
GROUP BY m.MedicineID, m.MedicineName
HAVING COUNT(pm.PrescriptionID) > 1;

-- Query 10 | Find patients treated by cardiology doctors
SELECT DISTINCT p.PatientID, pu.FirstName || ' ' || pu.LastName AS PatientName,
       du.FirstName || ' ' || du.LastName AS DoctorName, s.SpecialtyName
FROM Appointment a
JOIN Patient p ON a.PatientID = p.PatientID
JOIN Users pu ON p.UserID = pu.UserID
JOIN Doctor d ON a.DoctorID = d.DoctorID
JOIN Users du ON d.UserID = du.UserID
JOIN Specialty s ON d.SpecialtyID = s.SpecialtyID
WHERE s.SpecialtyName = 'Cardiology';
