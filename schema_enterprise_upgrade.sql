-- =====================================================
-- Enterprise Upgrade Migration
-- Seed Reception role permissions
-- =====================================================

-- Ensure Reception role exists
INSERT IGNORE INTO roles (role_name) VALUES ('Reception');

-- Get Reception role_id dynamically and insert permissions
-- Patients: view, add, edit
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
CROSS JOIN permissions p
WHERE r.role_name = 'Reception'
  AND (
    (p.module_name = 'patients' AND p.action_name IN ('view','add','edit'))
    OR (p.module_name = 'appointments' AND p.action_name IN ('view','add','edit'))
    OR (p.module_name = 'billing' AND p.action_name IN ('view','add'))
    OR (p.module_name = 'payments' AND p.action_name IN ('view','add'))
  );

-- Ensure consultation_end column exists in appointments (used by reception dashboard)
SET @col_exists = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'appointments' AND COLUMN_NAME = 'consultation_end');
SET @sql = IF(@col_exists = 0,
    'ALTER TABLE appointments ADD COLUMN consultation_end DATETIME NULL DEFAULT NULL',
    'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
