-- ============================================================
-- Doctor Management Module — Schema Upgrade (Idempotent)
-- ============================================================

-- ── Extend doctors table with professional details ──────────

-- Email
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'email');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN email VARCHAR(150) NULL AFTER phone', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Gender
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'gender');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN gender ENUM("Male","Female","Other") NULL AFTER doctor_name', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Date of Birth
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'date_of_birth');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN date_of_birth DATE NULL AFTER gender', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Profile Photo path
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'profile_photo');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN profile_photo VARCHAR(255) NULL AFTER doctor_name', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Address
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'address');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN address TEXT NULL AFTER email', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Qualification
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'qualification');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN qualification VARCHAR(200) NULL AFTER specialization', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Experience (years)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'experience_years');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN experience_years INT DEFAULT 0 AFTER qualification', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- License/Registration Number
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'license_number');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN license_number VARCHAR(100) NULL AFTER experience_years', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Consultation Fee (default)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'consultation_fee');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN consultation_fee DECIMAL(10,2) DEFAULT 0.00 AFTER license_number', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Follow-up Fee
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'followup_fee');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN followup_fee DECIMAL(10,2) DEFAULT 0.00 AFTER consultation_fee', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Emergency Fee
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'emergency_fee');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN emergency_fee DECIMAL(10,2) DEFAULT 0.00 AFTER followup_fee', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Status (Active/Inactive)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'status');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN status ENUM("Active","Inactive") DEFAULT "Active" AFTER emergency_fee', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Is Teleconsultation Enabled
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'is_teleconsultation');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN is_teleconsultation TINYINT DEFAULT 0 AFTER status', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Bio / About
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'bio');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN bio TEXT NULL AFTER is_teleconsultation', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Notes (internal admin notes)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'notes');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN notes TEXT NULL AFTER bio', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Updated at timestamp
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND COLUMN_NAME = 'updated_at');
SET @sql = IF(@col_exists = 0, 'ALTER TABLE doctors ADD COLUMN updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- ── Indexes ─────────────────────────────────────────────────

SET @idx_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND INDEX_NAME = 'idx_doctor_status');
SET @sql = IF(@idx_exists = 0, 'ALTER TABLE doctors ADD INDEX idx_doctor_status (status)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @idx_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doctors' AND INDEX_NAME = 'idx_doctor_specialization');
SET @sql = IF(@idx_exists = 0, 'ALTER TABLE doctors ADD INDEX idx_doctor_specialization (specialization)', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- ── Doctor Documents table ──────────────────────────────────

CREATE TABLE IF NOT EXISTS doctor_documents (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    document_name VARCHAR(200) NOT NULL,
    document_type VARCHAR(50) DEFAULT 'Certificate',
    file_path VARCHAR(500) NOT NULL,
    file_size INT DEFAULT 0,
    uploaded_by INT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes VARCHAR(500) NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    INDEX idx_doc_doctor (doctor_id)
);

-- ============================================================
-- Done
-- ============================================================
