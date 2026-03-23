-- =====================================================
-- CLINIC MANAGEMENT SYSTEM — Schema Migration
-- Run this AFTER the base schema.sql on existing databases
-- Safe to run multiple times (uses IF NOT EXISTS / IF EXISTS)
-- =====================================================

USE clinic_system;

-- Add missing columns to users (if upgrading from older schema)
ALTER TABLE users ADD COLUMN IF NOT EXISTS role_id INT DEFAULT 0;
ALTER TABLE users ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'Active';

-- Audit Logs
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

-- Enhanced bills table (add columns if upgrading)
ALTER TABLE bills ADD COLUMN IF NOT EXISTS bill_no VARCHAR(20) UNIQUE;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS doctor_id INT;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS appointment_id INT;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS subtotal DECIMAL(10,2) DEFAULT 0;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS discount DECIMAL(10,2) DEFAULT 0;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS tax DECIMAL(10,2) DEFAULT 0;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE bills ADD COLUMN IF NOT EXISTS due_date DATE;

-- Enhanced bill_items
ALTER TABLE bill_items ADD COLUMN IF NOT EXISTS item_type VARCHAR(20) DEFAULT 'service';
ALTER TABLE bill_items ADD COLUMN IF NOT EXISTS quantity INT DEFAULT 1;
ALTER TABLE bill_items ADD COLUMN IF NOT EXISTS unit_price DECIMAL(10,2) DEFAULT 0;
ALTER TABLE bill_items ADD COLUMN IF NOT EXISTS total_price DECIMAL(10,2) DEFAULT 0;

-- Seed services (if empty)
INSERT IGNORE INTO services (service_id, service_name, price, description) VALUES
(1, 'Consultation', 500.00, 'General consultation fee'),
(2, 'Follow-up Consultation', 300.00, 'Follow-up visit'),
(3, 'Blood Test', 800.00, 'Complete blood count'),
(4, 'X-Ray', 1200.00, 'X-Ray imaging'),
(5, 'ECG', 600.00, 'Electrocardiogram'),
(6, 'Ultrasound', 1500.00, 'Ultrasound scan'),
(7, 'Dressing', 200.00, 'Wound dressing'),
(8, 'Injection', 150.00, 'Injection administration');

-- Seed lab tests (if empty)
INSERT IGNORE INTO lab_tests (test_id, test_name, price, description) VALUES
(1, 'Complete Blood Count (CBC)', 350.00, 'Full blood count analysis'),
(2, 'Blood Sugar (Fasting)', 150.00, 'Fasting glucose level'),
(3, 'Lipid Profile', 600.00, 'Total cholesterol, HDL, LDL, Triglycerides'),
(4, 'Liver Function Test (LFT)', 800.00, 'Bilirubin, SGOT, SGPT, ALP'),
(5, 'Kidney Function Test (KFT)', 700.00, 'Creatinine, BUN, Uric Acid'),
(6, 'Thyroid Profile (T3, T4, TSH)', 900.00, 'Thyroid hormone levels'),
(7, 'Urine Routine', 200.00, 'Urine analysis'),
(8, 'HbA1c', 500.00, 'Glycated hemoglobin'),
(9, 'Vitamin D', 1200.00, '25-hydroxy vitamin D levels');

-- Default roles (if empty)
INSERT IGNORE INTO roles (role_id, role_name, description) VALUES
(1, 'Admin', 'Full system access'),
(2, 'Doctor', 'Doctor access'),
(3, 'Reception', 'Receptionist access');
