USE `mydb`;

SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================
-- 1. USERS (5 patient + 5 doctor + 2 admin = 12 user)
-- =====================================================
INSERT INTO Users (UserName, UserEmail, UserPassword, UserRole) VALUES
('Ahmet Yilmaz',   'ahmet.yilmaz@mail.com',   'pass1234', 'patient'),
('Elif Kaya',      'elif.kaya@mail.com',       'pass1234', 'patient'),
('Mehmet Demir',   'mehmet.demir@mail.com',    'pass1234', 'patient'),
('Zeynep Celik',   'zeynep.celik@mail.com',    'pass1234', 'patient'),
('Can Arslan',     'can.arslan@mail.com',       'pass1234', 'patient'),
('Dr. Ayse Sahin', 'ayse.sahin@hospital.com',  'docpass1', 'doctor'),
('Dr. Burak Ozkan','burak.ozkan@hospital.com', 'docpass2', 'doctor'),
('Dr. Selin Tas',  'selin.tas@hospital.com',   'docpass3', 'doctor'),
('Dr. Emre Kurt',  'emre.kurt@hospital.com',   'docpass4', 'doctor'),
('Dr. Nida Polat', 'nida.polat@hospital.com',  'docpass5', 'doctor'),
('Admin Ali',      'admin.ali@hospital.com',   'adminpass1', 'admin'),
('Admin Fatma',    'admin.fatma@hospital.com', 'adminpass2', 'admin');

-- =====================================================
-- 2. ADMIN (UserID 11, 12)
-- =====================================================
INSERT INTO Admin (Users_UserID) VALUES (11), (12);

-- =====================================================
-- 3. HOSPITALS
-- =====================================================
INSERT INTO Hospitals (HospitalName, HospitalPhone, HospitalAddress) VALUES
('Acibadem Hastanesi',    '02123456789', 'Kadikoy, Istanbul'),
('Memorial Hastanesi',    '02129876543', 'Sisli, Istanbul'),
('Ankara Sehir Hastanesi','03121234567', 'Cankaya, Ankara');

-- =====================================================
-- 4. HOSPITAL PHONES (multi-valued)
-- =====================================================
INSERT INTO HospitalPhone (Hospitals_HospitalID, HospitalPhoneNumber) VALUES
(1, '02123456789'),
(1, '02123456790'),
(2, '02129876543'),
(2, '02129876544'),
(3, '03121234567');

-- =====================================================
-- 5. DEPARTMENTS
-- =====================================================
INSERT INTO Departments (DepartmentName, Hospitals_HospitalID) VALUES
('Cardiology',    1),
('Neurology',     1),
('Orthopedics',   2),
('Pediatrics',    2),
('Dermatology',   3),
('General Surgery', 3);

-- =====================================================
-- 6. PATIENTS (UserID 1-5)
-- =====================================================
INSERT INTO Patients (PatientName, PatientSurname, Users_UserID) VALUES
('Ahmet',  'Yilmaz', 1),
('Elif',   'Kaya',   2),
('Mehmet', 'Demir',  3),
('Zeynep', 'Celik',  4),
('Can',    'Arslan',  5);

-- =====================================================
-- 7. INSURANCE (PatientID 1-5)
-- =====================================================
INSERT INTO Insurance (InsuranceStatus, Patients_PatientID) VALUES
('Valid',          1),
('Valid',          2),
('Expired',        3),
('Non-existence',  4),
('Valid',          5);

-- =====================================================
-- 8. PATIENT PHONES (multi-valued)
-- =====================================================
INSERT INTO PatientPhone (Patients_PatientID, PatientPhoneNumber) VALUES
(1, '05321112233'),
(1, '05324445566'),
(2, '05331234567'),
(3, '05359876543'),
(3, '05351112222'),
(4, '05362223344'),
(5, '05373334455');

-- =====================================================
-- 9. DOCTORS (UserID 6-10)
-- =====================================================
INSERT INTO Doctors (DoctorName, DoctorSurname, Users_UserID, Departments_DepartmentID) VALUES
('Ayse',  'Sahin', 6,  1),
('Burak', 'Ozkan', 7,  2),
('Selin', 'Tas',   8,  3),
('Emre',  'Kurt',  9,  4),
('Nida',  'Polat', 10, 5);

-- =====================================================
-- 10. DOCTOR PHONES (multi-valued)
-- =====================================================
INSERT INTO DoctorPhone (Doctors_DoctorID, DoctorPhoneNumber) VALUES
(1, '05401112233'),
(1, '05404445566'),
(2, '05411234567'),
(3, '05429876543'),
(4, '05431112222'),
(5, '05442223344');

-- =====================================================
-- 11. SPECIALTY
-- =====================================================
INSERT INTO Specialty (SpecialtyName) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology'),
('Internal Medicine');

-- =====================================================
-- 12. DOCTOR SPECIALTY (N:M)
-- =====================================================
INSERT INTO DoctorSpecialty (Doctors_DoctorID, Specialty_SpecialtyID) VALUES
(1, 1), -- Ayse: Cardiology
(1, 6), -- Ayse: Internal Medicine
(2, 2), -- Burak: Neurology
(2, 6), -- Burak: Internal Medicine
(3, 3), -- Selin: Orthopedics
(4, 4), -- Emre: Pediatrics
(5, 5); -- Nida: Dermatology

-- =====================================================
-- 13. APPOINTMENTS
-- =====================================================
INSERT INTO Appointments (AppointmentDate, AppointmentTime, AppointmentStatus, Patients_PatientID, Doctors_DoctorID) VALUES
('2026-05-01', '09:00:00', 'completed',  1, 1),
('2026-05-02', '10:30:00', 'completed',  2, 2),
('2026-05-03', '11:00:00', 'completed',  3, 3),
('2026-05-04', '14:00:00', 'completed',  4, 4),
('2026-05-05', '15:30:00', 'completed',  5, 5),
('2026-05-06', '09:30:00', 'cancelled',  1, 2),
('2026-05-07', '10:00:00', 'completed',  2, 1),
('2026-05-08', '13:00:00', 'scheduled',  3, 4),
('2026-05-09', '14:30:00', 'scheduled',  4, 3),
('2026-05-10', '16:00:00', 'scheduled',  5, 2),
('2026-05-11', '09:00:00', 'completed',  1, 3),
('2026-05-12', '11:30:00', 'completed',  2, 5);

-- =====================================================
-- 14. PRESCRIPTIONS (weak entity — completed randevular için)
-- =====================================================
INSERT INTO Prescriptions (PrescriptionNo, Appointments_AppointmentID, PrescriptionContent, PrescriptionExpireDate) VALUES
(1, 1, 'Aspirin 100mg - 1x1, Metoprolol 50mg - 2x1', '2026-08-01'),
(1, 2, 'Gabapentin 300mg - 3x1, Paracetamol 500mg - 2x1', '2026-07-15'),
(1, 3, 'Ibuprofen 400mg - 3x1, Calcium 500mg - 1x1', '2026-06-30'),
(1, 4, 'Amoxicillin 250mg - 3x1, Vitamin D 1000IU - 1x1', '2026-06-15'),
(1, 5, 'Betamethasone cream - 2x1, Cetirizine 10mg - 1x1', '2026-07-01'),
(1, 7, 'Aspirin 100mg - 1x1, Lisinopril 10mg - 1x1', '2026-08-15'),
(1, 11,'Ibuprofen 400mg - 2x1, Omeprazole 20mg - 1x1', '2026-07-30');

-- =====================================================
-- 15. LAB RESULTS (weak entity)
-- =====================================================
INSERT INTO LabResults (LabResultNo, Appointments_AppointmentID, LabResultDate, LabResultTestName, LabResultResultValue) VALUES
(1, 1, '2026-05-01', 'Complete Blood Count', 'Normal'),
(2, 1, '2026-05-01', 'Cholesterol',          '210 mg/dL'),
(1, 2, '2026-05-02', 'MRI Brain',            'No abnormality'),
(1, 3, '2026-05-03', 'X-Ray Knee',           'Mild arthritis'),
(1, 4, '2026-05-04', 'Blood Glucose',        '95 mg/dL'),
(1, 5, '2026-05-05', 'Skin Allergy Test',    'Positive - Dust mites'),
(1, 7, '2026-05-07', 'ECG',                  'Normal sinus rhythm'),
(1, 11,'2026-05-11', 'Blood Pressure',       '130/85 mmHg');

-- =====================================================
-- 16. BILLING
-- =====================================================
INSERT INTO Billing (BillingFee, BillingDate, BillingStatus, Appointments_AppointmentID, Hospitals_HospitalID) VALUES
(450.00,  '2026-05-01 09:45:00', 'paid',    1, 1),
(380.00,  '2026-05-02 11:15:00', 'paid',    2, 1),
(520.00,  '2026-05-03 11:45:00', 'paid',    3, 2),
(290.00,  '2026-05-04 14:45:00', 'pending', 4, 2),
(610.00,  '2026-05-05 16:15:00', 'paid',    5, 3),
(480.00,  '2026-05-07 10:45:00', 'paid',    7, 1),
(350.00,  '2026-05-11 09:45:00', 'pending', 11,2),
(275.00,  '2026-05-12 12:15:00', 'pending', 12,3);

SET FOREIGN_KEY_CHECKS = 1;

-- Verify
SELECT 'Users'        AS TableName, COUNT(*) AS RecordCount FROM Users
UNION ALL SELECT 'Patients',    COUNT(*) FROM Patients
UNION ALL SELECT 'Doctors',     COUNT(*) FROM Doctors
UNION ALL SELECT 'Admin',       COUNT(*) FROM Admin
UNION ALL SELECT 'Hospitals',   COUNT(*) FROM Hospitals
UNION ALL SELECT 'Departments', COUNT(*) FROM Departments
UNION ALL SELECT 'Appointments',COUNT(*) FROM Appointments
UNION ALL SELECT 'Prescriptions',COUNT(*) FROM Prescriptions
UNION ALL SELECT 'LabResults',  COUNT(*) FROM LabResults
UNION ALL SELECT 'Billing',     COUNT(*) FROM Billing
UNION ALL SELECT 'Insurance',   COUNT(*) FROM Insurance
UNION ALL SELECT 'Specialty',   COUNT(*) FROM Specialty
UNION ALL SELECT 'DoctorSpecialty', COUNT(*) FROM DoctorSpecialty;