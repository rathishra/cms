-- ============================================================
-- Doctor Login — Schema Upgrade (Idempotent)
-- Adds doctor_id linkage to users table
-- ============================================================

-- Add doctor_id column to users table (nullable, only for Doctor-role users)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'doctor_id');
SET @sql = IF(@col_exists = 0,
    'ALTER TABLE users ADD COLUMN doctor_id INT NULL DEFAULT NULL AFTER role_id',
    'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add index on doctor_id
SET @idx_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND INDEX_NAME = 'idx_users_doctor');
SET @sql = IF(@idx_exists = 0,
    'ALTER TABLE users ADD INDEX idx_users_doctor (doctor_id)',
    'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ============================================================
-- Done
-- ============================================================
