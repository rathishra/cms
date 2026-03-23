-- ============================================================
-- HOSPITAL MANAGEMENT SYSTEM — COMPREHENSIVE TEST DATA SEED
-- Password for all test users: Test@1234
-- Run: mysql -u root clinic_system < seed_test_data.sql
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1. CLINIC SETTINGS
-- ============================================================
INSERT INTO settings (setting_key, setting_value) VALUES
('clinic_name',    'CityMed Hospital & Research Centre'),
('clinic_phone',   '+91-9876543210'),
('clinic_email',   'info@citymedhospital.com'),
('clinic_address', '42, Healthcare Avenue, MG Road, Bangalore - 560001, Karnataka')
ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value);

-- ============================================================
-- 2. DEPARTMENTS (add 6 more to existing 4)
-- ============================================================
INSERT IGNORE INTO departments (department_id, department_name, description, status) VALUES
(5,  'Emergency Medicine',  'Emergency & Trauma Care',               'Active'),
(6,  'Pediatrics',          'Child Health & Development',            'Active'),
(7,  'Gynecology & Obstetrics','Women Health & Maternity',           'Active'),
(8,  'Dermatology',         'Skin, Hair & Nail Disorders',           'Active'),
(9,  'ENT',                 'Ear, Nose & Throat',                    'Active'),
(10, 'Ophthalmology',       'Eye Care & Vision',                     'Active'),
(11, 'Radiology',           'Imaging & Diagnostics',                 'Active'),
(12, 'Physiotherapy',       'Rehabilitation & Physical Therapy',     'Active');

-- ============================================================
-- 3. DOCTORS (add 6 more to existing 4)
-- ============================================================
INSERT IGNORE INTO doctors
(doctor_id, doctor_name, specialization, qualification, experience_years,
 consultation_fee, followup_fee, department_id, phone, email, status) VALUES
(11, 'Dr. Priya Nair',       'Pediatrics',             'MBBS, MD (Pediatrics)', 8,  500.00, 300.00, 6,  '9876501234', 'priya.nair@citymed.com',     'Active'),
(12, 'Dr. Ananya Sharma',    'Gynecology & Obstetrics','MBBS, MS (OBG)',        12, 700.00, 400.00, 7,  '9876502345', 'ananya.sharma@citymed.com',  'Active'),
(13, 'Dr. Vikram Reddy',     'Emergency Medicine',     'MBBS, MD (EM)',         6,  400.00, 250.00, 5,  '9876503456', 'vikram.reddy@citymed.com',   'Active'),
(14, 'Dr. Sunita Patel',     'Dermatology',            'MBBS, MD (Derma)',      10, 600.00, 350.00, 8,  '9876504567', 'sunita.patel@citymed.com',   'Active'),
(15, 'Dr. Arjun Menon',      'ENT',                    'MBBS, MS (ENT)',        7,  550.00, 300.00, 9,  '9876505678', 'arjun.menon@citymed.com',    'Active'),
(16, 'Dr. Kavitha Iyer',     'Ophthalmology',          'MBBS, MS (Ophth)',      9,  600.00, 350.00, 10, '9876506789', 'kavitha.iyer@citymed.com',   'Active');

-- Link doctor1 user to doctor Vaikkumadhi
UPDATE users SET doctor_id = 8 WHERE username = 'doctor1';

-- ============================================================
-- 4. NEW USERS (doctor + reception + nurse roles)
-- Password: Test@1234 = $2y$10$MGrD9qWe44NHZdjhS1WLPeQen463QWFwDKRZOrWwSDEzad5vAw7oq
-- ============================================================
INSERT IGNORE INTO users (user_id, username, password, role, doctor_id, status) VALUES
(10, 'dr.priya',     '$2y$10$MGrD9qWe44NHZdjhS1WLPeQen463QWFwDKRZOrWwSDEzad5vAw7oq', 'Doctor',    11, 'Active'),
(11, 'dr.ananya',    '$2y$10$MGrD9qWe44NHZdjhS1WLPeQen463QWFwDKRZOrWwSDEzad5vAw7oq', 'Doctor',    12, 'Active'),
(12, 'reception2',   '$2y$10$MGrD9qWe44NHZdjhS1WLPeQen463QWFwDKRZOrWwSDEzad5vAw7oq', 'Reception', NULL, 'Active'),
(13, 'nurse.admin',  '$2y$10$MGrD9qWe44NHZdjhS1WLPeQen463QWFwDKRZOrWwSDEzad5vAw7oq', 'Reception', NULL, 'Active');

-- ============================================================
-- 5. STAFF
-- ============================================================
INSERT IGNORE INTO staff
(staff_id, employee_id, staff_name, gender, role, department_id, mobile, email,
 joining_date, salary, qualification, status) VALUES
(1,  'STF-0001', 'Meena Krishnan',    'Female', 'Head Nurse',           1,  '9600001111', 'meena.k@citymed.com',    '2020-01-15', 35000.00, 'B.Sc Nursing',   'Active'),
(2,  'STF-0002', 'Rajesh Kumar',      'Male',   'Ward Boy',             1,  '9600002222', 'rajesh.k@citymed.com',   '2021-03-10', 18000.00, '12th Pass',      'Active'),
(3,  'STF-0003', 'Lakshmi Devi',      'Female', 'Staff Nurse',          2,  '9600003333', 'lakshmi.d@citymed.com',  '2021-06-01', 28000.00, 'GNM Nursing',    'Active'),
(4,  'STF-0004', 'Suresh Babu',       'Male',   'Pharmacist',           NULL,'9600004444','suresh.b@citymed.com',   '2019-11-20', 32000.00, 'B.Pharm',        'Active'),
(5,  'STF-0005', 'Anitha Ramesh',     'Female', 'Lab Technician',       NULL,'9600005555','anitha.r@citymed.com',   '2022-02-14', 27000.00, 'DMLT',           'Active'),
(6,  'STF-0006', 'Deepak Singh',      'Male',   'Receptionist',         NULL,'9600006666','deepak.s@citymed.com',   '2023-04-05', 22000.00, 'BCA',            'Active'),
(7,  'STF-0007', 'Pooja Verma',       'Female', 'Nurse',                5,  '9600007777', 'pooja.v@citymed.com',    '2022-09-01', 26000.00, 'B.Sc Nursing',   'Active'),
(8,  'STF-0008', 'Anil Sharma',       'Male',   'Ambulance Driver',     NULL,'9600008888','anil.s@citymed.com',     '2020-07-15', 20000.00, '10th Pass',      'Active');

-- ============================================================
-- 6. PATIENTS (15 comprehensive patients)
-- ============================================================
INSERT IGNORE INTO patients
(patient_id, patient_name, first_name, last_name, gender, dob, mobile, email, blood_group,
 address, emergency_contact_name, emergency_contact_phone, emergency_contact_relation, notes, status) VALUES
(1,  'Ramesh Kumar',       'Ramesh',    'Kumar',       'Male',   '1978-05-12', '9500001001', 'ramesh.k@gmail.com',    'B+',  '12, Anna Nagar, Chennai',          'Kamala',    '9500001002', 'Spouse', 'Hypertension, Type 2 Diabetes. Allergy: Penicillin.',          'Active'),
(2,  'Kavitha Suresh',     'Kavitha',   'Suresh',      'Female', '1985-08-22', '9500002001', 'kavitha.s@gmail.com',   'O+',  '45, Gandhi Street, Coimbatore',    'Suresh',    '9500002002', 'Spouse', 'Asthma. Allergy: Sulfa drugs.',                                 'Active'),
(3,  'Mohan Raj',          'Mohan',     'Raj',         'Male',   '1965-11-30', '9500003001', 'mohan.r@gmail.com',     'A+',  '8, Velachery Road, Chennai',       'Valli',     '9500003002', 'Spouse', 'Cardiac history, Hypertension.',                                'Active'),
(4,  'Anjali Mehta',       'Anjali',    'Mehta',       'Female', '1992-03-14', '9500004001', 'anjali.m@gmail.com',    'AB+', '22, Residency Road, Bangalore',    'Rahul',     '9500004002', 'Spouse', 'Allergy: Aspirin.',                                              'Active'),
(5,  'Vijay Krishnamurthy','Vijay',     'Krishnamurthy','Male',  '1955-07-04', '9500005001', 'vijay.km@gmail.com',    'O-',  '56, MG Road, Mysore',              'Geetha',    '9500005002', 'Spouse', 'COPD, Diabetes.',                                                'Active'),
(6,  'Preethi Balaji',     'Preethi',   'Balaji',      'Female', '2000-12-25', '9500006001', 'preethi.b@gmail.com',   'B-',  '3, Lake View, Hyderabad',          'Balaji',    '9500006002', 'Father', 'No significant history.',                                        'Active'),
(7,  'Arjun Patel',        'Arjun',     'Patel',       'Male',   '1990-06-18', '9500007001', 'arjun.p@gmail.com',     'A-',  '19, Linking Road, Mumbai',         'Sita',      '9500007002', 'Mother', 'Epilepsy. Allergy: Phenytoin (rash).',                           'Active'),
(8,  'Sunita Gupta',       'Sunita',    'Gupta',       'Female', '1972-09-08', '9500008001', 'sunita.g@gmail.com',    'O+',  '78, Civil Lines, Delhi',           'Rakesh',    '9500008002', 'Spouse', 'Hypothyroidism, Hypertension.',                                  'Active'),
(9,  'Karthik Selvan',     'Karthik',   'Selvan',      'Male',   '1988-01-20', '9500009001', 'karthik.s@gmail.com',   'B+',  '34, Velankanni Nagar, Trichy',     'Mala',      '9500009002', 'Spouse', 'No significant history.',                                        'Active'),
(10, 'Meena Devi',         'Meena',     'Devi',        'Female', '1980-04-15', '9500010001', 'meena.d@gmail.com',     'A+',  '67, Raja Street, Madurai',         'Selvam',    '9500010002', 'Spouse', 'Rheumatoid Arthritis. Allergy: NSAIDs.',                         'Active'),
(13, 'Balamurugan T',      'Balamurugan','T',          'Male',   '1975-10-10', '9500011001', 'bala.t@gmail.com',      'AB-', '90, Poes Garden, Chennai',         'Usha',      '9500011002', 'Spouse', 'Post-MI, Stent placed 2020. Allergy: Iodine.',                  'Active'),
(14, 'Nithya Krishnan',    'Nithya',    'Krishnan',    'Female', '1995-02-28', '9500012001', 'nithya.k@gmail.com',    'B+',  '15, Boat Club Road, Pondicherry',  'Krishnan',  '9500012002', 'Father', 'No significant history.',                                        'Active'),
(15, 'Sameer Khan',        'Sameer',    'Khan',        'Male',   '2010-08-05', '9500013001', 'sameer.k@gmail.com',    'O+',  '22, Frazer Town, Bangalore',       'Ahmed',     '9500013002', 'Father', 'Asthma.',                                                        'Active'),
(16, 'Rekha Nambiar',      'Rekha',     'Nambiar',     'Female', '1960-05-20', '9500014001', 'rekha.n@gmail.com',     'A-',  '7, Fort Road, Thrissur',           'Nambiar',   '9500014002', 'Spouse', 'Osteoporosis, Diabetes. Allergy: Latex.',                        'Active'),
(17, 'Deepak Malhotra',    'Deepak',    'Malhotra',    'Male',   '1982-11-11', '9500015001', 'deepak.m@gmail.com',    'B+',  '44, Sector 15, Chandigarh',        'Sunita',    '9500015002', 'Spouse', 'Migraine, Anxiety.',                                             'Active');

-- ============================================================
-- 7. MEDICINES (30 common hospital medicines)
-- ============================================================
INSERT IGNORE INTO medicines
(medicine_id, medicine_name, generic_name, category, manufacturer, unit,
 stock_quantity, reorder_level, purchase_price, price, expiry_date, batch_number) VALUES
(1,  'Paracetamol 500mg',     'Paracetamol',       'Analgesic',       'Sun Pharma',    'Tablet',  500, 50,  2.50,  5.00,  '2026-06-30', 'PCM-2024-001'),
(2,  'Amoxicillin 500mg',     'Amoxicillin',       'Antibiotic',      'Cipla',         'Capsule', 300, 50,  8.00,  15.00, '2025-12-31', 'AMX-2024-002'),
(3,  'Metformin 500mg',       'Metformin',         'Antidiabetic',    'Lupin',         'Tablet',  400, 50,  3.00,  6.00,  '2026-03-31', 'MET-2024-003'),
(4,  'Amlodipine 5mg',        'Amlodipine',        'Antihypertensive','Dr. Reddys',    'Tablet',  350, 50,  4.00,  8.00,  '2026-08-31', 'AML-2024-004'),
(5,  'Atorvastatin 10mg',     'Atorvastatin',      'Statin',          'Zydus',         'Tablet',  300, 50,  5.00,  10.00, '2026-09-30', 'ATV-2024-005'),
(6,  'Omeprazole 20mg',       'Omeprazole',        'PPI',             'Alkem',         'Capsule', 250, 40,  4.50,  9.00,  '2025-11-30', 'OMP-2024-006'),
(7,  'Azithromycin 500mg',    'Azithromycin',      'Antibiotic',      'Cipla',         'Tablet',  200, 30,  15.00, 30.00, '2025-10-31', 'AZI-2024-007'),
(8,  'Ibuprofen 400mg',       'Ibuprofen',         'NSAID',           'Sun Pharma',    'Tablet',  400, 50,  3.50,  7.00,  '2026-05-31', 'IBU-2024-008'),
(9,  'Cetirizine 10mg',       'Cetirizine',        'Antihistamine',   'Mankind',       'Tablet',  300, 40,  2.00,  4.00,  '2026-07-31', 'CTZ-2024-009'),
(10, 'Pantoprazole 40mg',     'Pantoprazole',      'PPI',             'Emcure',        'Tablet',  200, 30,  6.00,  12.00, '2025-12-31', 'PNT-2024-010'),
(11, 'Doxycycline 100mg',     'Doxycycline',       'Antibiotic',      'Abbott',        'Capsule', 150, 30,  10.00, 20.00, '2025-09-30', 'DOX-2024-011'),
(12, 'Metronidazole 400mg',   'Metronidazole',     'Antibiotic',      'Cipla',         'Tablet',  200, 30,  3.00,  6.00,  '2026-01-31', 'MTR-2024-012'),
(13, 'Salbutamol Inhaler',    'Salbutamol',        'Bronchodilator',  'GlaxoSmithKline','Inhaler',80, 15,  95.00, 180.00,'2025-08-31', 'SAL-2024-013'),
(14, 'Insulin Glargine 100U', 'Insulin Glargine',  'Insulin',         'Novo Nordisk',  'Vial',    50,  10,  450.00,850.00,'2025-06-30', 'INS-2024-014'),
(15, 'Lisinopril 10mg',       'Lisinopril',        'ACE Inhibitor',   'Torrent',       'Tablet',  250, 40,  5.00,  10.00, '2026-04-30', 'LSN-2024-015'),
(16, 'Clopidogrel 75mg',      'Clopidogrel',       'Antiplatelet',    'Sun Pharma',    'Tablet',  200, 30,  8.00,  16.00, '2026-02-28', 'CLO-2024-016'),
(17, 'Losartan 50mg',         'Losartan',          'ARB',             'Lupin',         'Tablet',  200, 30,  7.00,  14.00, '2026-06-30', 'LOS-2024-017'),
(18, 'Furosemide 40mg',       'Furosemide',        'Diuretic',        'Neon',          'Tablet',  200, 30,  2.50,  5.00,  '2026-01-31', 'FUR-2024-018'),
(19, 'Warfarin 5mg',          'Warfarin',          'Anticoagulant',   'Nicholas',      'Tablet',  100, 20,  6.00,  12.00, '2025-07-31', 'WAR-2024-019'),
(20, 'Prednisolone 10mg',     'Prednisolone',      'Corticosteroid',  'Samarth',       'Tablet',  150, 25,  4.00,  8.00,  '2025-11-30', 'PRD-2024-020'),
(21, 'Vitamin D3 60000IU',    'Cholecalciferol',   'Supplement',      'Cadila',        'Capsule', 200, 30,  12.00, 25.00, '2026-09-30', 'VTD-2024-021'),
(22, 'B-Complex Injection',   'B Complex',         'Supplement',      'Aristo',        'Injection',100,20,  18.00, 35.00, '2025-12-31', 'BCX-2024-022'),
(23, 'Normal Saline 500ml',   'Sodium Chloride',   'IV Fluid',        'Baxter',        'Bottle',  200, 40,  35.00, 60.00, '2025-12-31', 'NSL-2024-023'),
(24, 'Ringer Lactate 500ml',  'Ringer Lactate',    'IV Fluid',        'Baxter',        'Bottle',  150, 30,  38.00, 65.00, '2025-12-31', 'RLT-2024-024'),
(25, 'Ceftriaxone 1g Inj',    'Ceftriaxone',       'Antibiotic',      'Aurobindo',     'Injection',100,20,  55.00,100.00, '2025-09-30', 'CFT-2024-025'),
(26, 'Ondansetron 4mg',       'Ondansetron',       'Antiemetic',      'Cipla',         'Tablet',  200, 30,  5.00,  10.00, '2026-03-31', 'OND-2024-026'),
(27, 'Tramadol 50mg',         'Tramadol',          'Analgesic',       'Mankind',       'Tablet',  100, 20,  8.00,  15.00, '2025-10-31', 'TRM-2024-027'),
(28, 'Hydrocortisone 100mg',  'Hydrocortisone',    'Corticosteroid',  'Pfizer',        'Injection',60, 15,  35.00, 65.00, '2025-08-31', 'HYD-2024-028'),
(29, 'Digoxin 0.25mg',        'Digoxin',           'Cardiac',         'Sun Pharma',    'Tablet',  100, 20,  4.50,  9.00,  '2026-02-28', 'DGX-2024-029'),
(30, 'Clonazepam 0.5mg',      'Clonazepam',        'Anxiolytic',      'Roche',         'Tablet',  80,  15,  7.00,  14.00, '2025-11-30', 'CLN-2024-030');

-- ============================================================
-- 8. APPOINTMENTS (past completed + upcoming)
-- ============================================================
INSERT IGNORE INTO appointments
(appointment_id, patient_id, doctor_id, department_id,
 appointment_date, appointment_time, status, visit_type, priority, reason, token_no) VALUES
-- Completed past appointments
(101, 1,  7,  4,  '2026-03-01', '09:00:00', 'Completed', 'New Visit',   'Normal',  'High BP and dizziness',               1),
(102, 2,  9,  4,  '2026-03-02', '10:30:00', 'Completed', 'Follow-up',   'Normal',  'Asthma follow-up',                    2),
(103, 3,  7,  4,  '2026-03-05', '11:00:00', 'Completed', 'Follow-up',   'High',    'Chest pain follow-up',                3),
(104, 4,  14, 8,  '2026-03-08', '14:00:00', 'Completed', 'New Visit',   'Normal',  'Skin rash on arms',                   1),
(105, 5,  10, 4,  '2026-03-10', '09:30:00', 'Completed', 'Follow-up',   'Normal',  'COPD review',                         2),
(106, 6,  11, 6,  '2026-03-12', '16:00:00', 'Completed', 'New Visit',   'Normal',  'Fever with cough',                    1),
(107, 7,  10, 4,  '2026-03-15', '10:00:00', 'Completed', 'Follow-up',   'Normal',  'Epilepsy medication review',          3),
(108, 8,  9,  4,  '2026-03-18', '11:30:00', 'Completed', 'Follow-up',   'Normal',  'Thyroid checkup',                     4),
-- Upcoming appointments
(109, 9,  7,  4,  '2026-03-25', '09:00:00', 'Scheduled', 'New Visit',   'Normal',  'Stomach pain',                        1),
(110, 10, 9,  4,  '2026-03-25', '10:00:00', 'Scheduled', 'Follow-up',   'Normal',  'Joint pain review',                   2),
(111, 1,  7,  4,  '2026-03-26', '09:30:00', 'Scheduled', 'Follow-up',   'Normal',  'BP follow-up',                        1),
(112, 13, 8,  1,  '2026-03-26', '14:00:00', 'Scheduled', 'Follow-up',   'High',    'Post-stent cardiac review',           2),
(113, 15, 11, 6,  '2026-03-27', '16:00:00', 'Scheduled', 'New Visit',   'Normal',  'Child wheezing',                      1),
(114, 14, 12, 7,  '2026-03-28', '11:00:00', 'Scheduled', 'New Visit',   'Normal',  'Routine gynec checkup',               1),
(115, 17, 10, 4,  '2026-03-29', '09:00:00', 'Scheduled', 'Follow-up',   'Normal',  'Migraine management',                 1);

-- ============================================================
-- 9. OPD REGISTRATIONS
-- ============================================================
INSERT IGNORE INTO opd_registrations
(opd_id, opd_number, patient_id, doctor_id, department_id, visit_date, visit_time,
 token_number, visit_type, triage_level, chief_complaint,
 bp_systolic, bp_diastolic, temperature, pulse_rate, spo2, weight, height, bmi,
 status, queue_position, waiting_since, seen_at, completed_at,
 consultation_fee, payment_status, registered_by) VALUES
(1, 'OPD-2026-0001', 1,  7,  4, '2026-03-01', '09:00:00', '1',  'New Visit',  'Non-Urgent',  'High blood pressure, occasional dizziness',          150, 95, 37.0, 82, 98, 75.0, 170.0, 25.95, 'Completed', 1,  '2026-03-01 08:45:00', '2026-03-01 09:15:00', '2026-03-01 09:45:00', 500.00, 'Paid',    1),
(2, 'OPD-2026-0002', 2,  9,  4, '2026-03-02', '10:30:00', '2',  'Follow-up',  'Non-Urgent',  'Asthma follow-up, wheezing resolved',                120, 80, 36.8, 76, 99, 58.0, 162.0, 22.10, 'Completed', 2,  '2026-03-02 10:15:00', '2026-03-02 10:45:00', '2026-03-02 11:15:00', 300.00, 'Paid',    1),
(3, 'OPD-2026-0003', 3,  7,  4, '2026-03-05', '11:00:00', '1',  'Follow-up',  'Urgent',      'Chest pain, shortness of breath',                    160,100, 37.2, 95, 96, 82.0, 168.0, 29.05, 'Completed', 1,  '2026-03-05 10:45:00', '2026-03-05 11:10:00', '2026-03-05 11:50:00', 500.00, 'Paid',    3),
(4, 'OPD-2026-0004', 4,  14, 8, '2026-03-08', '14:00:00', '1',  'New Visit',  'Non-Urgent',  'Skin rash, itching on both arms since 1 week',       118, 76, 36.6, 72, 99, 55.0, 163.0, 20.70, 'Completed', 1,  '2026-03-08 13:45:00', '2026-03-08 14:20:00', '2026-03-08 14:55:00', 600.00, 'Paid',    3),
(5, 'OPD-2026-0005', 5,  10, 4, '2026-03-10', '09:30:00', '1',  'Follow-up',  'Semi-Urgent', 'COPD exacerbation, increased breathlessness',        148, 92, 37.4, 90, 93, 68.0, 165.0, 24.98, 'Completed', 1,  '2026-03-10 09:15:00', '2026-03-10 09:45:00', '2026-03-10 10:30:00', 400.00, 'Paid',    3),
(6, 'OPD-2026-0006', 6,  11, 6, '2026-03-12', '16:00:00', '1',  'New Visit',  'Semi-Urgent', 'High fever 103F, cough and cold for 3 days',         110, 70, 38.8, 98, 97, 52.0, 158.0, 20.83, 'Completed', 1,  '2026-03-12 15:45:00', '2026-03-12 16:20:00', '2026-03-12 16:50:00', 500.00, 'Paid',    3),
-- Today's OPD queue
(7, 'OPD-2026-0007', 9,  7,  4, '2026-03-23', '09:00:00', '1',  'New Visit',  'Non-Urgent',  'Stomach pain and nausea since yesterday',            124, 82, 37.0, 78, 99, 70.0, 174.0, 23.12, 'Completed', 1,  '2026-03-23 08:45:00', '2026-03-23 09:15:00', '2026-03-23 09:40:00', 500.00, 'Paid',    1),
(8, 'OPD-2026-0008', 10, 9,  4, '2026-03-23', '10:00:00', '2',  'Follow-up',  'Non-Urgent',  'Joint pain review, better with medication',          130, 84, 36.8, 74, 98, 72.0, 160.0, 28.13, 'In Progress',2, '2026-03-23 09:45:00', '2026-03-23 10:05:00', NULL,                  500.00, 'Pending', 1),
(9, 'OPD-2026-0009', 17, 10, 4, '2026-03-23', '10:30:00', '1',  'Follow-up',  'Non-Urgent',  'Migraine, headache twice this week',                 128, 82, 36.9, 76, 99, 78.0, 178.0, 24.63, 'Waiting',  3,  '2026-03-23 10:15:00', NULL,                  NULL,                  400.00, 'Pending', 1),
(10,'OPD-2026-0010', 16, 9,  4, '2026-03-23', '11:00:00', '3',  'Follow-up',  'Semi-Urgent', 'Diabetes management, sugar levels high',             138, 88, 37.1, 80, 98, 65.0, 155.0, 27.06, 'Waiting',  4,  '2026-03-23 10:50:00', NULL,                  NULL,                  400.00, 'Pending', 1);

-- ============================================================
-- 10. IPD ADMISSIONS
-- ============================================================
INSERT IGNORE INTO ipd_admissions
(admission_id, admission_number, patient_id, doctor_id, department_id, ward_id, bed_id,
 admission_date, admission_time, admission_type, diagnosis_on_admission,
 deposit_amount, status, admitted_by) VALUES
-- Active admission - Bed GA-003 (bed_id=3)
(1, 'IPD-2026-0001', 3, 7, 4, 1, 3,
 '2026-03-20', '11:30:00', 'Emergency',
 'Acute MI — ST elevation, troponin positive. For CCU monitoring and management.',
 50000.00, 'Active', 1),
-- Active admission - Semi-Private (bed_id=12, SP-001)
(2, 'IPD-2026-0002', 5, 10, 4, 4, 12,
 '2026-03-21', '14:00:00', 'Elective',
 'COPD exacerbation Grade III, requires IV bronchodilators and O2 support.',
 25000.00, 'Active', 1),
-- Discharged admission
(3, 'IPD-2026-0003', 8, 9, 4, 2, 6,
 '2026-03-15', '09:00:00', 'Elective',
 'Hypothyroidism with metabolic syndrome, dose titration required.',
 15000.00, 'Discharged', 1);

-- Update beds to occupied/released
UPDATE ipd_beds SET status='Occupied', current_admission_id=1 WHERE bed_id=3;
UPDATE ipd_beds SET status='Occupied', current_admission_id=2 WHERE bed_id=12;

-- ============================================================
-- 11. IPD VITALS
-- ============================================================
INSERT IGNORE INTO ipd_vitals
(admission_id, patient_id, recorded_at,
 bp_systolic, bp_diastolic, temperature, pulse_rate, spo2,
 weight, respiratory_rate, blood_sugar, notes, recorded_by) VALUES
-- Admission 1 (Mohan Raj - MI)
(1, 3, '2026-03-20 12:00:00', 158, 98, 37.2, 98,  94, 82.0, 22, 145.0, 'On O2 @ 4L/min, cardiac monitor attached', 1),
(1, 3, '2026-03-20 18:00:00', 145, 92, 37.0, 90,  95, 82.0, 20, 138.0, 'Responding to medication', 1),
(1, 3, '2026-03-21 06:00:00', 138, 88, 36.8, 84,  96, 82.0, 18, 132.0, 'Improved', 1),
(1, 3, '2026-03-22 06:00:00', 130, 84, 36.7, 80,  97, 82.0, 18, 125.0, 'Stable, mobilizing', 1),
(1, 3, '2026-03-23 06:00:00', 128, 82, 36.8, 78,  97, 82.0, 17, 122.0, 'Good recovery', 1),
-- Admission 2 (Vijay - COPD)
(2, 5, '2026-03-21 15:00:00', 148, 92, 37.4, 92,  90, 68.0, 24, 180.0, 'SpO2 low, O2 via mask 8L/min', 1),
(2, 5, '2026-03-22 06:00:00', 142, 88, 37.1, 86,  92, 68.0, 22, 165.0, 'SpO2 improved with nebulization', 1),
(2, 5, '2026-03-23 06:00:00', 138, 86, 37.0, 82,  93, 68.0, 20, 158.0, 'Stable', 1),
-- Admission 3 (Sunita - Thyroid, discharged)
(3, 8, '2026-03-15 10:00:00', 128, 82, 36.8, 76, 99, 72.0, 16, 118.0, 'Initial vitals', 1),
(3, 8, '2026-03-18 06:00:00', 122, 78, 36.7, 72, 99, 71.5, 16, 112.0, 'Stable, ready for discharge', 1);

-- ============================================================
-- 12. IPD NURSING NOTES
-- ============================================================
INSERT IGNORE INTO ipd_nursing_notes
(admission_id, patient_id, note_type, note_text, noted_by, noted_at) VALUES
(1, 3, 'Nursing',   'Patient admitted via Emergency with chest pain. ECG done, cardiology notified. IV line secured, blood samples sent.', 1, '2026-03-20 11:45:00'),
(1, 3, 'Nursing',   'IV Heparin started as per protocol. Aspirin 325mg given. Statins started.', 1, '2026-03-20 12:30:00'),
(1, 3, 'Nursing',   'Patient resting comfortably. Vitals stable. Diet — liquid only. Cardiac monitor shows sinus rhythm.', 1, '2026-03-21 07:00:00'),
(1, 3, 'Doctor',    'Patient improving. Troponin trending down. Echocardiogram ordered. Continue current management.', 1, '2026-03-22 10:00:00'),
(1, 3, 'Nursing',   'Echo done. Results forwarded to Dr. Rathish. Patient ambulatory in room.', 1, '2026-03-22 14:00:00'),
(2, 5, 'Nursing',   'COPD patient admitted with severe breathlessness. O2 saturation 88% on room air. O2 therapy started.', 1, '2026-03-21 14:30:00'),
(2, 5, 'Nursing',   'Nebulization with Ipratropium + Salbutamol started Q4H. IV Methylprednisolone given.', 1, '2026-03-21 15:30:00'),
(2, 5, 'Nursing',   'SpO2 improved to 92%. Patient able to speak in full sentences. Diet started — soft.', 1, '2026-03-22 08:00:00'),
(3, 8, 'Nursing',   'Patient admitted for thyroid dose adjustment. Baseline thyroid function tests sent.', 1, '2026-03-15 09:30:00'),
(3, 8, 'Doctor',    'TSH high, T4 low. Increase Thyroxine to 100mcg. Recheck TFT in 6 weeks.', 1, '2026-03-16 11:00:00'),
(3, 8, 'Nursing',   'Patient comfortable. Vitals stable. Ready for discharge tomorrow morning.', 1, '2026-03-17 20:00:00');

-- ============================================================
-- 13. IPD CHARGES
-- ============================================================
INSERT IGNORE INTO ipd_charges
(admission_id, patient_id, charge_date, charge_type, description,
 quantity, unit_price, total_amount, added_by) VALUES
-- Admission 1 (Mohan Raj - MI)
(1, 3, '2026-03-20', 'Bed',          'General Ward Bed Charges - Day 1',             1, 800.00,  800.00,  1),
(1, 3, '2026-03-20', 'Service',      'Emergency Consultation - Dr. Rathish',         1, 800.00,  800.00,  1),
(1, 3, '2026-03-20', 'Procedure',    'ECG (12-lead)',                                 1, 200.00,  200.00,  1),
(1, 3, '2026-03-20', 'Lab',          'Troponin I + CK-MB + CBC',                     1, 1500.00, 1500.00, 1),
(1, 3, '2026-03-20', 'Medicine',     'IV Heparin + Aspirin + Statin',                1, 650.00,  650.00,  1),
(1, 3, '2026-03-21', 'Bed',          'General Ward Bed Charges - Day 2',             1, 800.00,  800.00,  1),
(1, 3, '2026-03-21', 'Procedure',    '2D Echocardiogram',                            1, 2500.00, 2500.00, 1),
(1, 3, '2026-03-22', 'Bed',          'General Ward Bed Charges - Day 3',             1, 800.00,  800.00,  1),
(1, 3, '2026-03-22', 'Medicine',     'IV medications - Day 3',                       1, 450.00,  450.00,  1),
(1, 3, '2026-03-23', 'Bed',          'General Ward Bed Charges - Day 4',             1, 800.00,  800.00,  1),
-- Admission 2 (Vijay - COPD)
(2, 5, '2026-03-21', 'Bed',          'Semi-Private Ward Bed Charges - Day 1',        1, 1500.00, 1500.00, 1),
(2, 5, '2026-03-21', 'Service',      'Consultation - Dr. Magizhan',                  1, 600.00,  600.00,  1),
(2, 5, '2026-03-21', 'Medicine',     'IV Methylprednisolone + Nebulization',         1, 850.00,  850.00,  1),
(2, 5, '2026-03-22', 'Bed',          'Semi-Private Ward Bed Charges - Day 2',        1, 1500.00, 1500.00, 1),
(2, 5, '2026-03-22', 'Lab',          'ABG + CBC + CXR',                              1, 1200.00, 1200.00, 1),
(2, 5, '2026-03-23', 'Bed',          'Semi-Private Ward Bed Charges - Day 3',        1, 1500.00, 1500.00, 1),
-- Admission 3 (Sunita - discharged)
(3, 8, '2026-03-15', 'Bed',          'General Ward Bed Charges - Day 1',             1, 800.00,  800.00,  1),
(3, 8, '2026-03-15', 'Service',      'Consultation - Dr. Magizhan',                  1, 600.00,  600.00,  1),
(3, 8, '2026-03-15', 'Lab',          'TFT (T3, T4, TSH) + Lipid Profile',           1, 1200.00, 1200.00, 1),
(3, 8, '2026-03-16', 'Bed',          'General Ward Bed Charges - Day 2',             1, 800.00,  800.00,  1),
(3, 8, '2026-03-17', 'Bed',          'General Ward Bed Charges - Day 3',             1, 800.00,  800.00,  1),
(3, 8, '2026-03-17', 'Medicine',     'Thyroxine 100mcg + supplements',               1, 350.00,  350.00,  1);

-- ============================================================
-- 14. IPD DISCHARGE SUMMARY (for discharged admission 3)
-- ============================================================
INSERT IGNORE INTO ipd_discharge_summary
(admission_id, patient_id, discharge_date, discharge_time, discharge_condition,
 final_diagnosis, treatment_summary, medications_at_discharge,
 follow_up_date, follow_up_instructions, attending_doctor_id) VALUES
(3, 8, '2026-03-18', '11:00:00', 'Improved',
 'Primary Hypothyroidism with Metabolic Syndrome',
 'Patient admitted for Thyroxine dose adjustment. Baseline TFT showed TSH 12.4 (high), T4 0.6 (low). Dose increased from 75mcg to 100mcg. Lipid profile elevated — Atorvastatin started. Patient educated about medication compliance.',
 'Thyroxine 100mcg OD empty stomach, Atorvastatin 10mg OD night, Metformin 500mg BD with meals',
 '2026-04-28', 'Recheck TFT and Lipid Profile at 6 weeks. Maintain diet and exercise routine.',
 9);

-- Update admission 3 status
UPDATE ipd_admissions
SET status='Discharged', discharge_date='2026-03-18', discharge_time='11:00:00',
    discharge_type='Regular', length_of_stay=3
WHERE admission_id=3;

-- Release discharged bed
UPDATE ipd_beds SET status='Available', current_admission_id=NULL WHERE bed_id=6;

-- ============================================================
-- 15. PRESCRIPTIONS
-- ============================================================
INSERT IGNORE INTO prescriptions (prescription_id, patient_id, doctor_id, appointment_id, diagnosis, notes, created_at) VALUES
(1,  1,  7,  101, 'Essential Hypertension Grade II', 'Review after 4 weeks. Reduce salt intake.', '2026-03-01 09:45:00'),
(2,  2,  9,  102, 'Allergic Asthma — Controlled', 'Use inhaler before exercise.', '2026-03-02 11:15:00'),
(3,  3,  7,  103, 'Acute Coronary Syndrome — NSTEMI', 'Strict bedrest, low fat diet. Cardiac rehab.', '2026-03-05 11:50:00'),
(4,  4,  14, 104, 'Allergic Contact Dermatitis', 'Avoid allergen. Keep area clean and dry.', '2026-03-08 14:55:00'),
(5,  5,  10, 105, 'COPD — Gold Grade 3', 'Pulmonary rehab. Avoid smoke and dust.', '2026-03-10 10:30:00'),
(6,  6,  11, 106, 'Viral Upper Respiratory Infection', 'Rest and fluids. Return if not better in 5 days.', '2026-03-12 16:50:00'),
(7,  7,  10, 107, 'Juvenile Epilepsy — Controlled', 'Do not miss doses. Avoid driving.', '2026-03-15 10:30:00'),
(8,  8,  9,  108, 'Hypothyroidism', 'Take on empty stomach. Avoid calcium supplements within 4 hours.', '2026-03-18 11:00:00');

INSERT IGNORE INTO prescription_medicines
(prescription_id, medicine_id, medicine_name, dosage, frequency, duration, quantity, instructions) VALUES
-- Rx 1 - Hypertension
(1, 4,  'Amlodipine 5mg',     '5mg',     'Once Daily',    '30 days', 30,  'Morning after food'),
(1, 17, 'Losartan 50mg',      '50mg',    'Once Daily',    '30 days', 30,  'Morning after food'),
(1, 10, 'Pantoprazole 40mg',  '40mg',    'Once Daily',    '30 days', 30,  'Before breakfast'),
-- Rx 2 - Asthma
(2, 13, 'Salbutamol Inhaler', '2 puffs', 'SOS',           '30 days', 1,   'Use when breathless'),
(2, 20, 'Prednisolone 10mg',  '10mg',    'Once Daily',    '5 days',  5,   'Morning after food'),
-- Rx 3 - NSTEMI
(3, 5,  'Atorvastatin 10mg',  '10mg',    'Once Daily',    '30 days', 30,  'Night after food'),
(3, 16, 'Clopidogrel 75mg',   '75mg',    'Once Daily',    '30 days', 30,  'Morning after food'),
(3, 1,  'Paracetamol 500mg',  '500mg',   'Twice Daily',   '5 days',  10,  'After food for pain'),
-- Rx 5 - COPD
(5, 13, 'Salbutamol Inhaler', '2 puffs', 'Thrice Daily',  '30 days', 1,   'Before meals'),
(5, 20, 'Prednisolone 10mg',  '20mg',    'Once Daily',    '7 days',  7,   'Morning after food'),
-- Rx 6 - URI
(6, 1,  'Paracetamol 500mg',  '500mg',   'Thrice Daily',  '5 days',  15,  'After food'),
(6, 9,  'Cetirizine 10mg',    '10mg',    'Once Daily',    '5 days',  5,   'Night'),
(6, 2,  'Amoxicillin 500mg',  '500mg',   'Thrice Daily',  '7 days',  21,  'After food'),
-- Rx 8 - Hypothyroidism
(8, 3,  'Metformin 500mg',    '500mg',   'Twice Daily',   '30 days', 60,  'After food'),
(8, 5,  'Atorvastatin 10mg',  '10mg',    'Once Daily',    '30 days', 30,  'Night');

-- ============================================================
-- 16. LAB ORDERS
-- ============================================================
INSERT IGNORE INTO lab_orders
(order_id, order_no, patient_id, doctor_id, appointment_id,
 order_date, priority, overall_status, payment_status,
 total_amount, net_amount, created_by) VALUES
(1, 'LAB-2026-0001', 1,  7,  101, '2026-03-01 09:50:00', 'Normal',  'Report Generated', 'Paid',   650.00, 650.00, 1),
(2, 'LAB-2026-0002', 3,  7,  103, '2026-03-05 11:55:00', 'Urgent',  'Report Generated', 'Paid',   2200.00, 2200.00, 1),
(3, 'LAB-2026-0003', 5,  10, 105, '2026-03-10 10:35:00', 'Normal',  'Report Generated', 'Paid',   980.00, 980.00,  1),
(4, 'LAB-2026-0004', 8,  9,  108, '2026-03-18 10:00:00', 'Normal',  'Report Generated', 'Paid',   1450.00, 1450.00, 1),
(5, 'LAB-2026-0005', 9,  7,  NULL,'2026-03-23 09:50:00', 'Normal',  'Sample Collected', 'Unpaid', 750.00, 750.00,  1);

-- ============================================================
-- 17. BILLS
-- ============================================================
INSERT IGNORE INTO bills
(bill_id, bill_no, patient_id, doctor_id, appointment_id,
 bill_date, subtotal, discount, tax, total_amount, status,
 payment_mode, created_by) VALUES
(1,  'BILL-2026-001', 1,  7,  101, '2026-03-01', 1150.00, 0,    0, 1150.00, 'Paid',   'Cash',         1),
(2,  'BILL-2026-002', 2,  9,  102, '2026-03-02', 1280.00, 0,    0, 1280.00, 'Paid',   'UPI',          1),
(3,  'BILL-2026-003', 3,  7,  103, '2026-03-05', 2700.00, 0,    0, 2700.00, 'Paid',   'Card',         1),
(4,  'BILL-2026-004', 4,  14, 104, '2026-03-08', 1400.00, 0,    0, 1400.00, 'Paid',   'Cash',         1),
(5,  'BILL-2026-005', 5,  10, 105, '2026-03-10', 1380.00, 50,   0, 1330.00, 'Paid',   'UPI',          1),
(6,  'BILL-2026-006', 6,  11, 106, '2026-03-12', 1000.00, 0,    0, 1000.00, 'Paid',   'Cash',         1),
(7,  'BILL-2026-007', 7,  10, 107, '2026-03-15', 750.00,  0,    0, 750.00,  'Paid',   'Cash',         1),
(8,  'BILL-2026-008', 8,  9,  108, '2026-03-18', 2650.00, 0,    0, 2650.00, 'Paid',   'Insurance',    1),
(9,  'BILL-2026-009', 9,  7,  NULL,'2026-03-23', 1250.00, 0,    0, 1250.00, 'Unpaid', NULL,           1),
(10, 'BILL-2026-010', 10, 9,  NULL,'2026-03-23', 900.00,  0,    0, 900.00,  'Unpaid', NULL,           1);

-- Bill items
INSERT IGNORE INTO bill_items (bill_id, service_name, item_type, quantity, unit_price, total_price) VALUES
(1, 'OPD Consultation - Dr. Suruthi', 'Consultation', 1, 500.00, 500.00),
(1, 'CBC (Complete Blood Count)',     'Lab',          1, 350.00, 350.00),
(1, 'Lipid Profile',                  'Lab',          1, 300.00, 300.00),
(2, 'OPD Consultation - Dr. Magizhan','Consultation', 1, 400.00, 400.00),
(2, 'Chest X-Ray',                    'Radiology',    1, 380.00, 380.00),
(2, 'Pulmonary Function Test',        'Procedure',    1, 500.00, 500.00),
(3, 'OPD Consultation - Dr. Suruthi', 'Consultation', 1, 500.00, 500.00),
(3, 'ECG 12-Lead',                    'Procedure',    1, 200.00, 200.00),
(3, 'Troponin I',                     'Lab',          1, 800.00, 800.00),
(3, 'CK-MB',                          'Lab',          1, 600.00, 600.00),
(3, 'CBC',                            'Lab',          1, 350.00, 350.00),
(3, 'Echocardiogram',                 'Procedure',    1, 250.00, 250.00),
(4, 'OPD Consultation - Dr. Sunita',  'Consultation', 1, 600.00, 600.00),
(4, 'Skin Patch Test',                'Procedure',    1, 500.00, 500.00),
(4, 'Clobetasol Cream',               'Pharmacy',     2, 150.00, 300.00),
(5, 'OPD Consultation - Dr. Magizhan','Consultation', 1, 400.00, 400.00),
(5, 'ABG Analysis',                   'Lab',          1, 580.00, 580.00),
(5, 'Salbutamol Inhaler',             'Pharmacy',     1, 180.00, 180.00),
(5, 'Prednisolone 10mg (5 days)',      'Pharmacy',     5, 8.00,   40.00),
(6, 'OPD Consultation - Dr. Priya',   'Consultation', 1, 500.00, 500.00),
(6, 'Rapid Strep Test',               'Lab',          1, 250.00, 250.00),
(6, 'Amoxicillin 500mg (21 tabs)',     'Pharmacy',     21,15.00,  315.00),
(7, 'OPD Consultation - Dr. Magizhan','Consultation', 1, 400.00, 400.00),
(7, 'Anticonvulsant level',           'Lab',          1, 350.00, 350.00),
(8, 'OPD Consultation - Dr. Magizhan','Consultation', 1, 400.00, 400.00),
(8, 'TFT (T3, T4, TSH)',              'Lab',          1, 750.00, 750.00),
(8, 'Lipid Profile',                  'Lab',          1, 500.00, 500.00),
(8, 'Thyroxine 100mcg (30 tabs)',     'Pharmacy',     30, 8.00,   240.00),
(9, 'OPD Consultation - Dr. Suruthi', 'Consultation', 1, 500.00, 500.00),
(9, 'CBC + CMP',                      'Lab',          1, 750.00, 750.00),
(10,'OPD Consultation - Dr. Magizhan','Consultation', 1, 400.00, 400.00),
(10,'HbA1c',                          'Lab',          1, 350.00, 350.00),
(10,'FBS + PPBS',                     'Lab',          1, 150.00, 150.00);

-- ============================================================
-- 18. PAYMENTS (for paid bills)
-- ============================================================
INSERT IGNORE INTO payments (bill_id, payment_date, amount, payment_method, reference_no, received_by, received_by_name) VALUES
(1, '2026-03-01', 1150.00, 'Cash',      NULL,            1, 'Admin'),
(2, '2026-03-02', 1280.00, 'UPI',       'UPI-326781234', 1, 'Admin'),
(3, '2026-03-05', 2700.00, 'Card',      'TXN-456781234', 1, 'Admin'),
(4, '2026-03-08', 1400.00, 'Cash',      NULL,            3, 'reception1'),
(5, '2026-03-10', 1330.00, 'UPI',       'UPI-567891234', 3, 'reception1'),
(6, '2026-03-12', 1000.00, 'Cash',      NULL,            3, 'reception1'),
(7, '2026-03-15', 750.00,  'Cash',      NULL,            3, 'reception1'),
(8, '2026-03-18', 2650.00, 'Insurance', 'STAR-789012345',3, 'reception1');

-- ============================================================
-- 19. PATIENT TIMELINE (key events)
-- ============================================================
INSERT IGNORE INTO patient_timeline (patient_id, event_type, event_title, event_details, reference_id, created_at) VALUES
(1,  'OPD Visit',     'OPD Registration — Token #1',          'Visit: OPD-2026-0001. Complaint: High BP.',          1,  '2026-03-01 09:00:00'),
(2,  'OPD Visit',     'OPD Registration — Token #2',          'Visit: OPD-2026-0002. Complaint: Asthma follow-up.', 2,  '2026-03-02 10:30:00'),
(3,  'OPD Visit',     'OPD Registration — Token #1',          'Visit: OPD-2026-0003. Complaint: Chest pain.',       3,  '2026-03-05 11:00:00'),
(3,  'IPD Admission', 'Admitted — IPD-2026-0001',             'Acute MI. Ward: General Ward A, Bed GA-003.',        1,  '2026-03-20 11:30:00'),
(5,  'OPD Visit',     'OPD Registration — Token #1',          'Visit: OPD-2026-0005. Complaint: COPD review.',      5,  '2026-03-10 09:30:00'),
(5,  'IPD Admission', 'Admitted — IPD-2026-0002',             'COPD Exacerbation. Ward: Semi-Private, Bed SP-001.', 2,  '2026-03-21 14:00:00'),
(8,  'IPD Admission', 'Admitted — IPD-2026-0003',             'Hypothyroidism. Ward: General Ward B, Bed GB-001.',  3,  '2026-03-15 09:00:00'),
(8,  'Discharge',     'Discharged — IPD-2026-0003',           'LOS: 3 days. Condition: Improved. Follow-up: 4 wks.',3,  '2026-03-18 11:00:00');

-- Update last_visit_date for patients
UPDATE patients SET last_visit_date = '2026-03-23' WHERE patient_id IN (9, 10, 17, 16);
UPDATE patients SET last_visit_date = '2026-03-18' WHERE patient_id = 8;
UPDATE patients SET last_visit_date = '2026-03-15' WHERE patient_id = 7;
UPDATE patients SET last_visit_date = '2026-03-12' WHERE patient_id = 6;
UPDATE patients SET last_visit_date = '2026-03-10' WHERE patient_id = 5;
UPDATE patients SET last_visit_date = '2026-03-08' WHERE patient_id = 4;
UPDATE patients SET last_visit_date = '2026-03-05' WHERE patient_id = 3;
UPDATE patients SET last_visit_date = '2026-03-02' WHERE patient_id = 2;
UPDATE patients SET last_visit_date = '2026-03-01' WHERE patient_id = 1;

SET FOREIGN_KEY_CHECKS = 1;

SELECT 'TEST DATA SEEDED SUCCESSFULLY' AS result;
