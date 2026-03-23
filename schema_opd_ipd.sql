-- =============================================================
-- OPD / IPD Module Schema
-- Clinic Management System
-- =============================================================

-- OPD Registrations
CREATE TABLE IF NOT EXISTS opd_registrations (
  opd_id            INT AUTO_INCREMENT PRIMARY KEY,
  opd_number        VARCHAR(20) UNIQUE NOT NULL,
  patient_id        INT NOT NULL,
  appointment_id    INT DEFAULT NULL,
  doctor_id         INT NOT NULL,
  department_id     INT DEFAULT NULL,
  visit_date        DATE NOT NULL,
  visit_time        TIME NOT NULL,
  token_number      VARCHAR(10),
  visit_type        ENUM('New','Follow-up','Emergency','Referral') DEFAULT 'New',
  triage_level      ENUM('Emergency','Urgent','Semi-Urgent','Non-Urgent') DEFAULT 'Non-Urgent',
  chief_complaint   TEXT,
  referring_doctor  VARCHAR(100),
  bp_systolic       INT,
  bp_diastolic      INT,
  temperature       DECIMAL(4,1),
  pulse_rate        INT,
  spo2              INT,
  weight            DECIMAL(5,2),
  height            DECIMAL(5,2),
  respiratory_rate  INT,
  bmi               DECIMAL(4,2),
  status            ENUM('Waiting','In Progress','Completed','Referred','No-Show','Cancelled') DEFAULT 'Waiting',
  queue_position    INT,
  waiting_since     DATETIME,
  seen_at           DATETIME,
  completed_at      DATETIME,
  bill_id           INT DEFAULT NULL,
  consultation_fee  DECIMAL(10,2) DEFAULT 0.00,
  payment_status    ENUM('Pending','Paid','Waived') DEFAULT 'Pending',
  notes             TEXT,
  registered_by     INT,
  created_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- IPD Wards
CREATE TABLE IF NOT EXISTS ipd_wards (
  ward_id     INT AUTO_INCREMENT PRIMARY KEY,
  ward_name   VARCHAR(100) NOT NULL,
  ward_type   ENUM('General','Private','Semi-Private','ICU','NICU','PICU','Emergency','Maternity') DEFAULT 'General',
  floor       VARCHAR(20),
  capacity    INT DEFAULT 0,
  daily_rate  DECIMAL(10,2) DEFAULT 0.00,
  description TEXT,
  status      ENUM('Active','Inactive') DEFAULT 'Active',
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- IPD Beds
CREATE TABLE IF NOT EXISTS ipd_beds (
  bed_id               INT AUTO_INCREMENT PRIMARY KEY,
  ward_id              INT NOT NULL,
  bed_number           VARCHAR(20) NOT NULL,
  bed_type             ENUM('General','ICU','Private','Semi-Private') DEFAULT 'General',
  features             VARCHAR(200),
  daily_rate           DECIMAL(10,2) DEFAULT 0.00,
  status               ENUM('Available','Occupied','Reserved','Under Maintenance') DEFAULT 'Available',
  current_admission_id INT DEFAULT NULL,
  created_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- IPD Admissions
CREATE TABLE IF NOT EXISTS ipd_admissions (
  admission_id          INT AUTO_INCREMENT PRIMARY KEY,
  admission_number      VARCHAR(20) UNIQUE NOT NULL,
  patient_id            INT NOT NULL,
  doctor_id             INT NOT NULL,
  department_id         INT DEFAULT NULL,
  ward_id               INT NOT NULL,
  bed_id                INT NOT NULL,
  admission_date        DATE NOT NULL,
  admission_time        TIME NOT NULL,
  admission_type        ENUM('Emergency','Elective','Maternity','Trauma','Transfer') DEFAULT 'Elective',
  diagnosis_on_admission TEXT,
  referring_doctor      VARCHAR(100),
  insurance_provider    VARCHAR(100),
  insurance_number      VARCHAR(100),
  insurance_validity    DATE,
  status                ENUM('Active','Discharged','Transferred','LAMA','Expired') DEFAULT 'Active',
  discharge_date        DATE,
  discharge_time        TIME,
  discharge_type        ENUM('Regular','LAMA','Transfer','Expired') DEFAULT NULL,
  length_of_stay        INT,
  deposit_amount        DECIMAL(10,2) DEFAULT 0.00,
  bill_id               INT DEFAULT NULL,
  notes                 TEXT,
  admitted_by           INT,
  created_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- IPD Vitals
CREATE TABLE IF NOT EXISTS ipd_vitals (
  vital_id         INT AUTO_INCREMENT PRIMARY KEY,
  admission_id     INT NOT NULL,
  patient_id       INT NOT NULL,
  recorded_at      DATETIME NOT NULL,
  bp_systolic      INT,
  bp_diastolic     INT,
  temperature      DECIMAL(4,1),
  pulse_rate       INT,
  spo2             INT,
  weight           DECIMAL(5,2),
  respiratory_rate INT,
  urine_output     VARCHAR(50),
  blood_sugar      DECIMAL(5,1),
  notes            TEXT,
  recorded_by      INT,
  created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- IPD Nursing Notes
CREATE TABLE IF NOT EXISTS ipd_nursing_notes (
  note_id    INT AUTO_INCREMENT PRIMARY KEY,
  admission_id INT NOT NULL,
  patient_id INT NOT NULL,
  note_type  ENUM('Progress','Nursing','Doctor','Diet','Incident','Other') DEFAULT 'Nursing',
  note_text  TEXT NOT NULL,
  noted_by   INT,
  noted_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- IPD Daily Charges
CREATE TABLE IF NOT EXISTS ipd_charges (
  charge_id    INT AUTO_INCREMENT PRIMARY KEY,
  admission_id INT NOT NULL,
  patient_id   INT NOT NULL,
  charge_date  DATE NOT NULL,
  charge_type  ENUM('Bed','Service','Medicine','Procedure','Lab','Nursing','Miscellaneous') DEFAULT 'Bed',
  description  VARCHAR(200),
  quantity     INT DEFAULT 1,
  unit_price   DECIMAL(10,2) DEFAULT 0.00,
  total_amount DECIMAL(10,2) DEFAULT 0.00,
  added_by     INT,
  created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- IPD Discharge Summary
CREATE TABLE IF NOT EXISTS ipd_discharge_summary (
  discharge_id             INT AUTO_INCREMENT PRIMARY KEY,
  admission_id             INT NOT NULL,
  patient_id               INT NOT NULL,
  discharge_date           DATE NOT NULL,
  discharge_time           TIME NOT NULL,
  discharge_condition      ENUM('Recovered','Improved','Stable','Referred','LAMA','Expired') DEFAULT 'Improved',
  final_diagnosis          TEXT,
  treatment_summary        TEXT,
  procedures_done          TEXT,
  medications_at_discharge TEXT,
  follow_up_date           DATE,
  follow_up_instructions   TEXT,
  diet_advice              TEXT,
  activity_restrictions    TEXT,
  special_instructions     TEXT,
  attending_doctor_id      INT,
  created_at               TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Seed default wards (use INSERT IGNORE to be idempotent)
INSERT IGNORE INTO ipd_wards (ward_id, ward_name, ward_type, floor, capacity, daily_rate) VALUES
(1, 'General Ward A',   'General',      'Ground Floor', 20, 500.00),
(2, 'General Ward B',   'General',      'Ground Floor', 20, 500.00),
(3, 'Private Ward',     'Private',      '1st Floor',    10, 2000.00),
(4, 'Semi-Private Ward','Semi-Private', '1st Floor',    15, 1000.00),
(5, 'ICU',              'ICU',          '2nd Floor',     8, 5000.00),
(6, 'Maternity Ward',   'Maternity',    '2nd Floor',    12, 1500.00);

-- Seed default beds
INSERT IGNORE INTO ipd_beds (ward_id, bed_number, bed_type, daily_rate) VALUES
(1,'GA-001','General',500.00),(1,'GA-002','General',500.00),(1,'GA-003','General',500.00),
(1,'GA-004','General',500.00),(1,'GA-005','General',500.00),
(2,'GB-001','General',500.00),(2,'GB-002','General',500.00),(2,'GB-003','General',500.00),
(3,'PV-001','Private',2000.00),(3,'PV-002','Private',2000.00),(3,'PV-003','Private',2000.00),
(4,'SP-001','Semi-Private',1000.00),(4,'SP-002','Semi-Private',1000.00),
(5,'ICU-001','ICU',5000.00),(5,'ICU-002','ICU',5000.00),(5,'ICU-003','ICU',5000.00),
(6,'MAT-001','General',1500.00),(6,'MAT-002','General',1500.00),(6,'MAT-003','General',1500.00);

-- OPD/IPD Permissions
INSERT IGNORE INTO permissions (module_name, action_name, description) VALUES
('opd', 'view',   'View OPD registrations'),
('opd', 'add',    'Create OPD registrations'),
('opd', 'edit',   'Edit OPD registrations'),
('opd', 'delete', 'Delete OPD registrations'),
('ipd', 'view',   'View IPD admissions'),
('ipd', 'add',    'Create IPD admissions'),
('ipd', 'edit',   'Edit IPD admissions'),
('ipd', 'delete', 'Delete IPD admissions');

-- Admin: all OPD+IPD permissions
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT 1, permission_id FROM permissions WHERE module_name IN ('opd','ipd');

-- Reception: OPD view/add/edit + IPD view/add
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT 3, permission_id FROM permissions WHERE module_name='opd' AND action_name IN ('view','add','edit');
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT 3, permission_id FROM permissions WHERE module_name='ipd' AND action_name IN ('view','add');

-- Doctor: view both
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT 2, permission_id FROM permissions WHERE module_name IN ('opd','ipd') AND action_name='view';
