-- =====================================================
-- CLINIC MANAGEMENT SYSTEM — Complete Database Schema
-- Designed for MySQL / MariaDB
-- =====================================================

CREATE DATABASE IF NOT EXISTS clinic_system;
USE clinic_system;


-- =====================================================
-- USERS TABLE
-- System login users (Admin, Doctor, Receptionist)
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    role_id INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =====================================================
-- ROLES TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =====================================================
-- PERMISSIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS permissions (
    permission_id INT AUTO_INCREMENT PRIMARY KEY,
    module_name VARCHAR(50) NOT NULL,
    action_name VARCHAR(50) NOT NULL,
    description VARCHAR(255)
);


-- =====================================================
-- ROLE PERMISSIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS role_permissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT NOT NULL,
    permission_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE,
    FOREIGN KEY (permission_id) REFERENCES permissions(permission_id) ON DELETE CASCADE,
    UNIQUE KEY unique_role_perm (role_id, permission_id)
);


-- =====================================================
-- BRANCHES TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_code VARCHAR(20),
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_branch_status (status)
);


-- =====================================================
-- CLINICS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS clinics (
    clinic_id INT AUTO_INCREMENT PRIMARY KEY,
    clinic_name VARCHAR(150) NOT NULL,
    clinic_code VARCHAR(20),
    phone VARCHAR(20),
    email VARCHAR(100),
    website VARCHAR(150),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    registration_no VARCHAR(100),
    tax_number VARCHAR(50),
    logo VARCHAR(255),
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =====================================================
-- DEPARTMENTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);


-- =====================================================
-- STAFF TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    role VARCHAR(50),
    mobile VARCHAR(20),
    email VARCHAR(100),
    address TEXT,
    joining_date DATE,
    salary DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_staff_status (status)
);


-- =====================================================
-- DOCTORS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    department_id INT,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL,
    INDEX idx_doctor_dept (department_id)
);


-- =====================================================
-- PATIENTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    mobile VARCHAR(20),
    dob DATE,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_patient_name (patient_name),
    INDEX idx_patient_mobile (mobile)
);


-- =====================================================
-- DOCTOR SCHEDULE TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS doctor_schedule (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    day_of_week VARCHAR(20),
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    INDEX idx_schedule_doctor (doctor_id)
);


-- =====================================================
-- APPOINTMENTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    INDEX idx_appt_date (appointment_date),
    INDEX idx_appt_patient (patient_id),
    INDEX idx_appt_doctor (doctor_id),
    INDEX idx_appt_status (status)
);


-- =====================================================
-- PRESCRIPTIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_id INT,
    diagnosis TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE SET NULL,
    INDEX idx_presc_patient (patient_id),
    INDEX idx_presc_doctor (doctor_id)
);


-- =====================================================
-- MEDICINES TABLE (Pharmacy)
-- =====================================================

CREATE TABLE IF NOT EXISTS medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    manufacturer VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT DEFAULT 0,
    expiry_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_medicine_name (medicine_name),
    INDEX idx_medicine_expiry (expiry_date)
);


-- =====================================================
-- PRESCRIPTION MEDICINES TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS prescription_medicines (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(50),
    duration VARCHAR(50),
    instructions TEXT,
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(prescription_id) ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id) ON DELETE CASCADE
);


-- =====================================================
-- LAB TEST MASTER TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS lab_tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    test_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    description TEXT
);


-- =====================================================
-- PATIENT LAB TESTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS patient_lab_tests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    test_id INT NOT NULL,
    appointment_id INT,
    test_date DATE,
    result TEXT,
    status VARCHAR(50) DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id) ON DELETE CASCADE,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE SET NULL,
    INDEX idx_labtest_patient (patient_id),
    INDEX idx_labtest_status (status)
);


-- =====================================================
-- SERVICES TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    description TEXT
);


-- =====================================================
-- BILLS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS bills (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_no VARCHAR(20) UNIQUE,
    patient_id INT NOT NULL,
    doctor_id INT,
    appointment_id INT,
    subtotal DECIMAL(10,2) DEFAULT 0,
    discount DECIMAL(10,2) DEFAULT 0,
    tax DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    bill_date DATE NOT NULL,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'Unpaid',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    INDEX idx_bill_patient (patient_id),
    INDEX idx_bill_date (bill_date),
    INDEX idx_bill_status (status)
);


-- =====================================================
-- BILL ITEMS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS bill_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT NOT NULL,
    service_name VARCHAR(100),
    item_type VARCHAR(20) DEFAULT 'service',
    quantity INT DEFAULT 1,
    unit_price DECIMAL(10,2) DEFAULT 0,
    total_price DECIMAL(10,2) DEFAULT 0,
    price DECIMAL(10,2),
    FOREIGN KEY (bill_id) REFERENCES bills(bill_id) ON DELETE CASCADE
);


-- =====================================================
-- PAYMENTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    reference_no VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bill_id) REFERENCES bills(bill_id) ON DELETE CASCADE,
    INDEX idx_payment_bill (bill_id),
    INDEX idx_payment_date (payment_date)
);


-- =====================================================
-- MEDICAL HISTORY TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS medical_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    condition_name VARCHAR(100),
    treatment TEXT,
    doctor_notes TEXT,
    recorded_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    INDEX idx_history_patient (patient_id)
);


-- =====================================================
-- AUDIT LOGS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS audit_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    username VARCHAR(50),
    action VARCHAR(50),
    module VARCHAR(50),
    record_id INT,
    details TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_log_user (user_id),
    INDEX idx_log_module (module),
    INDEX idx_log_created (created_at)
);


-- =====================================================
-- DEFAULT DATA
-- =====================================================

-- Default admin user (password: admin123 - auto-hashed on first login)
INSERT INTO users (username, password, role, role_id) VALUES ('admin', 'admin123', 'Admin', 1);

-- Default roles
INSERT INTO roles (role_name, description) VALUES
('Admin', 'Full system access'),
('Doctor', 'Doctor access'),
('Reception', 'Receptionist access');

-- Default departments
INSERT INTO departments (department_name) VALUES
('General Medicine'),
('Cardiology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology'),
('ENT'),
('Ophthalmology'),
('Dental');

-- Default services
INSERT INTO services (service_name, price, description) VALUES
('Consultation', 500.00, 'General consultation fee'),
('Follow-up Consultation', 300.00, 'Follow-up visit'),
('Blood Test', 800.00, 'Complete blood count'),
('X-Ray', 1200.00, 'X-Ray imaging'),
('ECG', 600.00, 'Electrocardiogram'),
('Ultrasound', 1500.00, 'Ultrasound scan'),
('Dressing', 200.00, 'Wound dressing'),
('Injection', 150.00, 'Injection administration');

-- Default lab tests
INSERT INTO lab_tests (test_name, price, description) VALUES
('Complete Blood Count (CBC)', 350.00, 'Full blood count analysis'),
('Blood Sugar (Fasting)', 150.00, 'Fasting glucose level'),
('Blood Sugar (PP)', 150.00, 'Post-prandial glucose'),
('Lipid Profile', 600.00, 'Total cholesterol, HDL, LDL, Triglycerides'),
('Liver Function Test (LFT)', 800.00, 'Bilirubin, SGOT, SGPT, ALP'),
('Kidney Function Test (KFT)', 700.00, 'Creatinine, BUN, Uric Acid'),
('Thyroid Profile (T3, T4, TSH)', 900.00, 'Thyroid hormone levels'),
('Urine Routine', 200.00, 'Urine analysis'),
('HbA1c', 500.00, 'Glycated hemoglobin'),
('Vitamin D', 1200.00, '25-hydroxy vitamin D levels');
