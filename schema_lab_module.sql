-- ============================================================
-- LABORATORY MANAGEMENT MODULE - DATABASE MIGRATION
-- Enterprise Lab System with Billing & Payment Integration
-- ============================================================

-- 1. ENHANCE lab_tests master table
ALTER TABLE lab_tests
    ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'Active' AFTER tat_hours,
    ADD COLUMN IF NOT EXISTS department VARCHAR(50) DEFAULT NULL AFTER status,
    ADD COLUMN IF NOT EXISTS instructions TEXT DEFAULT NULL AFTER department;

-- 2. LAB TEST PACKAGES
CREATE TABLE IF NOT EXISTS lab_test_packages (
    package_id INT AUTO_INCREMENT PRIMARY KEY,
    package_name VARCHAR(150) NOT NULL,
    description TEXT,
    package_price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    discount_percent DECIMAL(5,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 3. PACKAGE ↔ TEST mapping
CREATE TABLE IF NOT EXISTS lab_package_tests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    package_id INT NOT NULL,
    test_id INT NOT NULL,
    FOREIGN KEY (package_id) REFERENCES lab_test_packages(package_id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id) ON DELETE CASCADE,
    UNIQUE KEY unique_pkg_test (package_id, test_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 4. LAB ORDERS (replaces basic patient_lab_tests for the order header)
CREATE TABLE IF NOT EXISTS lab_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_no VARCHAR(30) NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT DEFAULT NULL,
    appointment_id INT DEFAULT NULL,
    package_id INT DEFAULT NULL,
    order_date DATETIME NOT NULL,
    priority VARCHAR(20) DEFAULT 'Normal',
    notes TEXT,
    overall_status VARCHAR(30) DEFAULT 'Order Created',
    bill_id INT DEFAULT NULL,
    payment_status VARCHAR(20) DEFAULT 'Unpaid',
    total_amount DECIMAL(10,2) DEFAULT 0.00,
    discount DECIMAL(10,2) DEFAULT 0.00,
    tax DECIMAL(10,2) DEFAULT 0.00,
    net_amount DECIMAL(10,2) DEFAULT 0.00,
    created_by INT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    INDEX idx_order_no (order_no),
    INDEX idx_patient (patient_id),
    INDEX idx_status (overall_status),
    INDEX idx_order_date (order_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 5. LAB ORDER ITEMS (individual tests in an order)
CREATE TABLE IF NOT EXISTS lab_order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    test_id INT NOT NULL,
    test_price DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(30) DEFAULT 'Pending',
    sample_type VARCHAR(50) DEFAULT NULL,
    sample_collected_at DATETIME DEFAULT NULL,
    collected_by INT DEFAULT NULL,
    collected_by_name VARCHAR(100) DEFAULT NULL,
    processing_started_at DATETIME DEFAULT NULL,
    result_value TEXT DEFAULT NULL,
    result_status VARCHAR(20) DEFAULT NULL,
    normal_range VARCHAR(100) DEFAULT NULL,
    unit VARCHAR(30) DEFAULT NULL,
    remarks TEXT DEFAULT NULL,
    completed_at DATETIME DEFAULT NULL,
    report_file VARCHAR(255) DEFAULT NULL,
    FOREIGN KEY (order_id) REFERENCES lab_orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id),
    INDEX idx_order (order_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 6. LAB ORDER STATUS LOG (audit trail for status changes)
CREATE TABLE IF NOT EXISTS lab_order_status_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT DEFAULT NULL,
    old_status VARCHAR(30),
    new_status VARCHAR(30),
    changed_by INT DEFAULT NULL,
    changed_by_name VARCHAR(100) DEFAULT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES lab_orders(order_id) ON DELETE CASCADE,
    INDEX idx_order (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 7. LAB PAYMENTS (dedicated lab payment tracking)
CREATE TABLE IF NOT EXISTS lab_payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) DEFAULT 'Cash',
    payment_date DATETIME NOT NULL,
    reference_no VARCHAR(100) DEFAULT NULL,
    received_by INT DEFAULT NULL,
    received_by_name VARCHAR(100) DEFAULT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES lab_orders(order_id) ON DELETE CASCADE,
    INDEX idx_order (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 8. SEED DEFAULT TEST PACKAGES
INSERT INTO lab_test_packages (package_name, description, package_price, discount_percent) VALUES
('Complete Blood Count Package', 'Includes CBC, ESR, Blood Group, and Peripheral Smear', 800.00, 10.00),
('Full Body Checkup', 'Comprehensive health screening with blood, urine, liver, kidney, thyroid tests', 2500.00, 15.00),
('Diabetes Panel', 'Fasting Blood Sugar, HbA1c, Post Prandial Sugar, Lipid Profile', 1200.00, 10.00),
('Thyroid Profile', 'T3, T4, TSH complete thyroid evaluation', 900.00, 5.00),
('Liver Function Test Package', 'Complete liver panel including SGOT, SGPT, Bilirubin, Albumin', 1100.00, 10.00),
('Kidney Function Test Package', 'BUN, Creatinine, Uric Acid, Electrolytes', 1000.00, 10.00)
ON DUPLICATE KEY UPDATE package_name = VALUES(package_name);

-- 9. SEED COMMON LAB TESTS (if table is empty)
INSERT INTO lab_tests (test_name, category, sample_type, price, normal_range, unit, tat_hours, description)
SELECT * FROM (
    SELECT 'Complete Blood Count (CBC)' as test_name, 'Hematology' as category, 'Blood' as sample_type, 350.00 as price, '4.5-11.0' as normal_range, '10^3/uL' as unit, 4 as tat_hours, 'Complete blood cell count with differential' as description
    UNION ALL SELECT 'Hemoglobin', 'Hematology', 'Blood', 150.00, '12.0-17.5', 'g/dL', 2, 'Blood hemoglobin level'
    UNION ALL SELECT 'ESR', 'Hematology', 'Blood', 100.00, '0-20', 'mm/hr', 2, 'Erythrocyte Sedimentation Rate'
    UNION ALL SELECT 'Blood Group & Rh Type', 'Hematology', 'Blood', 200.00, NULL, NULL, 1, 'ABO blood group and Rh factor'
    UNION ALL SELECT 'Fasting Blood Sugar', 'Biochemistry', 'Blood', 100.00, '70-100', 'mg/dL', 2, 'Glucose level after fasting'
    UNION ALL SELECT 'Post Prandial Blood Sugar', 'Biochemistry', 'Blood', 100.00, '70-140', 'mg/dL', 2, 'Glucose level after meal'
    UNION ALL SELECT 'HbA1c', 'Biochemistry', 'Blood', 500.00, '4.0-5.6', '%', 6, 'Glycated hemoglobin - 3 month average'
    UNION ALL SELECT 'Lipid Profile', 'Biochemistry', 'Blood', 600.00, NULL, NULL, 6, 'Total Cholesterol, HDL, LDL, Triglycerides, VLDL'
    UNION ALL SELECT 'Liver Function Test (LFT)', 'Biochemistry', 'Blood', 700.00, NULL, NULL, 6, 'SGOT, SGPT, ALP, Bilirubin, Albumin, Total Protein'
    UNION ALL SELECT 'Kidney Function Test (KFT)', 'Biochemistry', 'Blood', 650.00, NULL, NULL, 6, 'BUN, Creatinine, Uric Acid, Electrolytes'
    UNION ALL SELECT 'Thyroid Profile (T3, T4, TSH)', 'Biochemistry', 'Blood', 800.00, NULL, NULL, 8, 'Complete thyroid hormone panel'
    UNION ALL SELECT 'Urine Routine', 'Biochemistry', 'Urine', 150.00, NULL, NULL, 2, 'Complete urine analysis with microscopy'
    UNION ALL SELECT 'Urine Culture', 'Microbiology', 'Urine', 500.00, NULL, NULL, 48, 'Urine culture and sensitivity'
    UNION ALL SELECT 'Blood Culture', 'Microbiology', 'Blood', 800.00, NULL, NULL, 72, 'Blood culture for pathogen identification'
    UNION ALL SELECT 'Chest X-Ray', 'Radiology', 'N/A', 400.00, NULL, NULL, 1, 'PA view chest radiograph'
    UNION ALL SELECT 'ECG', 'Radiology', 'N/A', 300.00, NULL, NULL, 1, '12-lead electrocardiogram'
    UNION ALL SELECT 'Ultrasound Abdomen', 'Radiology', 'N/A', 1200.00, NULL, NULL, 1, 'Complete abdominal ultrasound'
    UNION ALL SELECT 'Widal Test', 'Immunology', 'Blood', 300.00, NULL, NULL, 4, 'Typhoid fever screening'
    UNION ALL SELECT 'Dengue NS1 Antigen', 'Immunology', 'Blood', 600.00, NULL, NULL, 4, 'Dengue early detection'
    UNION ALL SELECT 'HIV Screening', 'Immunology', 'Blood', 400.00, NULL, NULL, 6, 'HIV 1 & 2 antibody test'
    UNION ALL SELECT 'Stool Routine', 'Pathology', 'Stool', 150.00, NULL, NULL, 2, 'Stool examination for parasites and occult blood'
    UNION ALL SELECT 'Pap Smear', 'Pathology', 'Swab', 500.00, NULL, NULL, 48, 'Cervical cytology screening'
) AS seed WHERE NOT EXISTS (SELECT 1 FROM lab_tests WHERE test_name = seed.test_name);

-- 10. Map tests to packages (link by test name)
INSERT IGNORE INTO lab_package_tests (package_id, test_id)
SELECT p.package_id, t.test_id FROM lab_test_packages p, lab_tests t
WHERE p.package_name = 'Complete Blood Count Package'
AND t.test_name IN ('Complete Blood Count (CBC)', 'ESR', 'Blood Group & Rh Type', 'Hemoglobin');

INSERT IGNORE INTO lab_package_tests (package_id, test_id)
SELECT p.package_id, t.test_id FROM lab_test_packages p, lab_tests t
WHERE p.package_name = 'Diabetes Panel'
AND t.test_name IN ('Fasting Blood Sugar', 'HbA1c', 'Post Prandial Blood Sugar', 'Lipid Profile');

INSERT IGNORE INTO lab_package_tests (package_id, test_id)
SELECT p.package_id, t.test_id FROM lab_test_packages p, lab_tests t
WHERE p.package_name = 'Thyroid Profile'
AND t.test_name IN ('Thyroid Profile (T3, T4, TSH)');

INSERT IGNORE INTO lab_package_tests (package_id, test_id)
SELECT p.package_id, t.test_id FROM lab_test_packages p, lab_tests t
WHERE p.package_name = 'Liver Function Test Package'
AND t.test_name IN ('Liver Function Test (LFT)');

INSERT IGNORE INTO lab_package_tests (package_id, test_id)
SELECT p.package_id, t.test_id FROM lab_test_packages p, lab_tests t
WHERE p.package_name = 'Kidney Function Test Package'
AND t.test_name IN ('Kidney Function Test (KFT)');

-- 11. Add Lab Technician role if not exists
INSERT INTO roles (role_name, description)
SELECT 'Lab Technician', 'Lab technician with sample and result access'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM roles WHERE role_name = 'Lab Technician');

-- 12. Add lab permissions for Reception role (create orders, view results)
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Reception' AND p.module_name = 'lab' AND p.action_name IN ('view', 'add')
AND NOT EXISTS (
    SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_id = p.permission_id
);

-- 13. Add lab permissions for Lab Technician role
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Lab Technician' AND p.module_name = 'lab'
AND NOT EXISTS (
    SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_id = p.permission_id
);

-- Give Lab Technician view access to patients
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r, permissions p
WHERE r.role_name = 'Lab Technician' AND p.module_name = 'patients' AND p.action_name = 'view'
AND NOT EXISTS (
    SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_id = p.permission_id
);

-- 14. Create Lab Technician user
INSERT INTO users (username, password, role, status)
SELECT 'labtech1', '$2y$10$placeholder', 'Lab Technician', 'Active'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'labtech1');
