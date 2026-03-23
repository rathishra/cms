-- ============================================================================
-- Patient Table Enterprise Upgrade Migration
-- Generated: 2026-03-19
-- Database: clinic_system (MySQL/MariaDB)
-- Description: Upgrades patients table from basic to enterprise-grade,
--              adds supporting tables for documents, notes, and timeline.
-- IDEMPOTENT: Safe to run multiple times.
-- ============================================================================

SET @dbname = DATABASE();

-- ============================================================================
-- 1. ADD NEW COLUMNS TO patients TABLE
-- ============================================================================

-- first_name
SET @tablename = 'patients';
SET @columnname = 'first_name';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN first_name VARCHAR(50) AFTER patient_name'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- last_name
SET @columnname = 'last_name';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN last_name VARCHAR(50) AFTER first_name'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- email
SET @columnname = 'email';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN email VARCHAR(100) AFTER mobile'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- alternate_mobile
SET @columnname = 'alternate_mobile';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN alternate_mobile VARCHAR(20) AFTER email'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- blood_group
SET @columnname = 'blood_group';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN blood_group VARCHAR(5) AFTER dob'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- street_address
SET @columnname = 'street_address';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN street_address VARCHAR(255) AFTER address'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- city
SET @columnname = 'city';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN city VARCHAR(50) AFTER street_address'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- state
SET @columnname = 'state';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN state VARCHAR(50) AFTER city'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- pincode
SET @columnname = 'pincode';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN pincode VARCHAR(10) AFTER state'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- emergency_contact_name
SET @columnname = 'emergency_contact_name';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN emergency_contact_name VARCHAR(100) AFTER pincode'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- emergency_contact_phone
SET @columnname = 'emergency_contact_phone';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN emergency_contact_phone VARCHAR(20) AFTER emergency_contact_name'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- emergency_contact_relation
SET @columnname = 'emergency_contact_relation';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN emergency_contact_relation VARCHAR(50) AFTER emergency_contact_phone'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- profile_photo
SET @columnname = 'profile_photo';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN profile_photo VARCHAR(255) AFTER emergency_contact_relation'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- notes
SET @columnname = 'notes';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN notes TEXT AFTER profile_photo'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- tags
SET @columnname = 'tags';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN tags VARCHAR(255) AFTER notes'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- status
SET @columnname = 'status';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN status VARCHAR(20) DEFAULT ''Active'' AFTER tags'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- last_visit_date
SET @columnname = 'last_visit_date';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN last_visit_date DATE AFTER status'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- updated_at
SET @columnname = 'updated_at';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE patients ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER created_at'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;


-- ============================================================================
-- 2. CREATE patient_documents TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS patient_documents (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    document_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50),
    file_size INT,
    category VARCHAR(50) DEFAULT 'General' COMMENT 'Lab, Prescription, Report, Insurance, General',
    uploaded_by INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    INDEX idx_doc_patient (patient_id),
    INDEX idx_doc_category (category)
);


-- ============================================================================
-- 3. CREATE patient_notes TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS patient_notes (
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    note_text TEXT NOT NULL,
    note_type VARCHAR(50) DEFAULT 'General' COMMENT 'General, Medical, Follow-up, Alert',
    created_by INT,
    created_by_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    INDEX idx_note_patient (patient_id)
);


-- ============================================================================
-- 4. CREATE patient_timeline TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS patient_timeline (
    timeline_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    event_type VARCHAR(50) NOT NULL COMMENT 'Registration, Appointment, Prescription, Lab Test, Billing, Payment, Note, Document',
    event_title VARCHAR(255) NOT NULL,
    event_details TEXT,
    reference_id INT,
    reference_table VARCHAR(50),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
    INDEX idx_timeline_patient (patient_id),
    INDEX idx_timeline_type (event_type),
    INDEX idx_timeline_date (created_at)
);


-- ============================================================================
-- 5. ADD INDEXES FOR NEW COLUMNS (idempotent via procedure)
-- ============================================================================

DROP PROCEDURE IF EXISTS AddIndexIfNotExists;

DELIMITER //
CREATE PROCEDURE AddIndexIfNotExists(
    IN p_table VARCHAR(64),
    IN p_index VARCHAR(64),
    IN p_columns VARCHAR(255)
)
BEGIN
    DECLARE index_exists INT DEFAULT 0;

    SELECT COUNT(*) INTO index_exists
    FROM INFORMATION_SCHEMA.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = p_table
      AND INDEX_NAME = p_index;

    IF index_exists = 0 THEN
        SET @sql_stmt = CONCAT('CREATE INDEX ', p_index, ' ON ', p_table, ' (', p_columns, ')');
        PREPARE stmt FROM @sql_stmt;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    END IF;
END //
DELIMITER ;

CALL AddIndexIfNotExists('patients', 'idx_patient_email', 'email');
CALL AddIndexIfNotExists('patients', 'idx_patient_city', 'city');
CALL AddIndexIfNotExists('patients', 'idx_patient_status', 'status');
CALL AddIndexIfNotExists('patients', 'idx_patient_last_visit', 'last_visit_date');
CALL AddIndexIfNotExists('patients', 'idx_patient_blood_group', 'blood_group');

DROP PROCEDURE IF EXISTS AddIndexIfNotExists;


-- ============================================================================
-- 6. MIGRATE EXISTING DATA
--    Split patient_name into first_name / last_name
--    Copy address into street_address
--    Only updates rows where first_name is still NULL (idempotent)
-- ============================================================================

-- Split patient_name: everything before the first space goes to first_name,
-- the rest goes to last_name. If there is no space, entire name is first_name.
UPDATE patients
SET first_name = CASE
        WHEN LOCATE(' ', TRIM(patient_name)) > 0
            THEN SUBSTRING_INDEX(TRIM(patient_name), ' ', 1)
        ELSE TRIM(patient_name)
    END,
    last_name = CASE
        WHEN LOCATE(' ', TRIM(patient_name)) > 0
            THEN TRIM(SUBSTRING(TRIM(patient_name), LOCATE(' ', TRIM(patient_name)) + 1))
        ELSE NULL
    END
WHERE first_name IS NULL
  AND patient_name IS NOT NULL;

-- Copy address to street_address for rows that haven't been migrated yet
UPDATE patients
SET street_address = address
WHERE street_address IS NULL
  AND address IS NOT NULL;

-- Set status to 'Active' for any existing rows that have NULL status
UPDATE patients
SET status = 'Active'
WHERE status IS NULL;


-- ============================================================================
-- Migration complete
-- ============================================================================
