-- ============================================================================
-- Appointment & Doctor Schedule Enterprise Upgrade Migration
-- Generated: 2026-03-19
-- Database: clinic_system (MySQL/MariaDB)
-- Description: Upgrades appointments and doctor_schedule tables, adds
--              appointment_status_log and doctor_leave supporting tables.
-- IDEMPOTENT: Safe to run multiple times.
-- ============================================================================

SET @dbname = DATABASE();

-- ============================================================================
-- 1. ADD NEW COLUMNS TO appointments TABLE
-- ============================================================================

-- department_id
SET @tablename = 'appointments';
SET @columnname = 'department_id';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN department_id INT NULL AFTER doctor_id'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- visit_type
SET @columnname = 'visit_type';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN visit_type VARCHAR(20) DEFAULT ''New Visit'' AFTER status'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- priority
SET @columnname = 'priority';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN priority VARCHAR(20) DEFAULT ''Normal'' AFTER visit_type'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- reason
SET @columnname = 'reason';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN reason TEXT AFTER priority'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- token_no
SET @columnname = 'token_no';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN token_no INT AFTER reason'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- checked_in_at
SET @columnname = 'checked_in_at';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN checked_in_at TIMESTAMP NULL AFTER token_no'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- consultation_start
SET @columnname = 'consultation_start';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN consultation_start TIMESTAMP NULL AFTER checked_in_at'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- consultation_end
SET @columnname = 'consultation_end';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN consultation_end TIMESTAMP NULL AFTER consultation_start'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- cancellation_reason
SET @columnname = 'cancellation_reason';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN cancellation_reason TEXT AFTER consultation_end'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- rescheduled_from
SET @columnname = 'rescheduled_from';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN rescheduled_from INT NULL AFTER cancellation_reason'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- is_teleconsultation
SET @columnname = 'is_teleconsultation';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN is_teleconsultation TINYINT DEFAULT 0 AFTER rescheduled_from'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- is_recurring
SET @columnname = 'is_recurring';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN is_recurring TINYINT DEFAULT 0 AFTER is_teleconsultation'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- recurring_parent_id
SET @columnname = 'recurring_parent_id';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN recurring_parent_id INT NULL AFTER is_recurring'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- updated_at
SET @columnname = 'updated_at';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER created_at'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- Add FK for department_id (idempotent via INFORMATION_SCHEMA check)
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = 'appointments' AND COLUMN_NAME = 'department_id' AND REFERENCED_TABLE_NAME = 'departments') > 0,
  'SELECT 1',
  'ALTER TABLE appointments ADD CONSTRAINT fk_appt_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;


-- ============================================================================
-- 2. ADD NEW COLUMNS TO doctor_schedule TABLE
-- ============================================================================

-- slot_duration
SET @tablename = 'doctor_schedule';
SET @columnname = 'slot_duration';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN slot_duration INT DEFAULT 15 AFTER end_time'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- break_start
SET @columnname = 'break_start';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN break_start TIME NULL AFTER slot_duration'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- break_end
SET @columnname = 'break_end';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN break_end TIME NULL AFTER break_start'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- is_available
SET @columnname = 'is_available';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN is_available TINYINT DEFAULT 1 AFTER break_end'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- max_patients
SET @columnname = 'max_patients';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN max_patients INT DEFAULT 20 AFTER is_available'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- status
SET @columnname = 'status';
SET @preparedStatement = (SELECT IF(
  (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = @dbname AND TABLE_NAME = @tablename AND COLUMN_NAME = @columnname) > 0,
  'SELECT 1',
  'ALTER TABLE doctor_schedule ADD COLUMN status VARCHAR(20) DEFAULT ''Active'' AFTER max_patients'
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;


-- ============================================================================
-- 3. CREATE appointment_status_log TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS appointment_status_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    old_status VARCHAR(30),
    new_status VARCHAR(30) NOT NULL,
    changed_by INT,
    changed_by_name VARCHAR(100),
    reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE,
    INDEX idx_status_log_appt (appointment_id)
);


-- ============================================================================
-- 4. CREATE doctor_leave TABLE
-- ============================================================================

CREATE TABLE IF NOT EXISTS doctor_leave (
    leave_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    leave_date DATE NOT NULL,
    leave_type VARCHAR(50) DEFAULT 'Full Day',
    reason VARCHAR(255),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE,
    INDEX idx_leave_doctor (doctor_id),
    INDEX idx_leave_date (leave_date),
    UNIQUE KEY unique_doctor_leave (doctor_id, leave_date)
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

CALL AddIndexIfNotExists('appointments', 'idx_appt_visit_type', 'visit_type');
CALL AddIndexIfNotExists('appointments', 'idx_appt_priority', 'priority');
CALL AddIndexIfNotExists('appointments', 'idx_appt_department', 'department_id');
CALL AddIndexIfNotExists('appointments', 'idx_appt_token_no', 'token_no');

DROP PROCEDURE IF EXISTS AddIndexIfNotExists;


-- ============================================================================
-- 6. SEED DOCTOR SCHEDULES FOR EXISTING DOCTORS (7, 8, 9, 10)
--    Only inserts if no schedule rows exist for the given doctor.
-- ============================================================================

INSERT INTO doctor_schedule (doctor_id, day_of_week, start_time, end_time, slot_duration, break_start, break_end)
SELECT d.doctor_id, day.day_name, '09:00:00', '17:00:00', 15, '13:00:00', '14:00:00'
FROM (SELECT 7 AS doctor_id UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) d
CROSS JOIN (
    SELECT 'Monday' AS day_name UNION ALL
    SELECT 'Tuesday' UNION ALL
    SELECT 'Wednesday' UNION ALL
    SELECT 'Thursday' UNION ALL
    SELECT 'Friday' UNION ALL
    SELECT 'Saturday'
) day
WHERE NOT EXISTS (
    SELECT 1 FROM doctor_schedule ds WHERE ds.doctor_id = d.doctor_id
)
AND EXISTS (
    SELECT 1 FROM doctors doc WHERE doc.doctor_id = d.doctor_id
);


-- ============================================================================
-- 7. UPDATE EXISTING APPOINTMENTS
--    Set defaults for visit_type and priority where NULL (idempotent)
-- ============================================================================

UPDATE appointments
SET visit_type = 'New Visit'
WHERE visit_type IS NULL;

UPDATE appointments
SET priority = 'Normal'
WHERE priority IS NULL;


-- ============================================================================
-- Migration complete
-- ============================================================================
