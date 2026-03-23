-- ============================================================
-- LAB TEST REFERENCE RANGES — WHO/Clinical Standards
-- Gender & Age-based Normal Ranges with Critical Thresholds
-- ============================================================

CREATE TABLE IF NOT EXISTS lab_test_ranges (
    range_id INT AUTO_INCREMENT PRIMARY KEY,
    test_id INT NOT NULL,
    gender VARCHAR(10) DEFAULT 'All',
    age_group VARCHAR(30) DEFAULT 'Adult',
    normal_min DECIMAL(12,4) DEFAULT NULL,
    normal_max DECIMAL(12,4) DEFAULT NULL,
    low_critical DECIMAL(12,4) DEFAULT NULL,
    high_critical DECIMAL(12,4) DEFAULT NULL,
    unit VARCHAR(30) DEFAULT NULL,
    display_range VARCHAR(100) DEFAULT NULL,
    remark_low VARCHAR(150) DEFAULT 'Below normal range',
    remark_high VARCHAR(150) DEFAULT 'Above normal range',
    remark_critical_low VARCHAR(150) DEFAULT 'Critically low — immediate attention required',
    remark_critical_high VARCHAR(150) DEFAULT 'Critically high — immediate attention required',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id) ON DELETE CASCADE,
    INDEX idx_test_gender_age (test_id, gender, age_group)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Add interpretation columns to lab_order_items
ALTER TABLE lab_order_items
    ADD COLUMN IF NOT EXISTS interpreted_status VARCHAR(20) DEFAULT NULL AFTER result_status,
    ADD COLUMN IF NOT EXISTS interpretation_remark VARCHAR(255) DEFAULT NULL AFTER interpreted_status,
    ADD COLUMN IF NOT EXISTS is_critical TINYINT(1) DEFAULT 0 AFTER interpretation_remark;

-- Add report columns to lab_orders
ALTER TABLE lab_orders
    ADD COLUMN IF NOT EXISTS report_generated_at DATETIME DEFAULT NULL AFTER updated_at,
    ADD COLUMN IF NOT EXISTS has_critical TINYINT(1) DEFAULT 0 AFTER report_generated_at,
    ADD COLUMN IF NOT EXISTS verified_by INT DEFAULT NULL AFTER has_critical,
    ADD COLUMN IF NOT EXISTS verified_by_name VARCHAR(100) DEFAULT NULL AFTER verified_by,
    ADD COLUMN IF NOT EXISTS verified_at DATETIME DEFAULT NULL AFTER verified_by_name;

-- ============================================================
-- SEED REFERENCE RANGES — WHO/Clinical Standards
-- ============================================================

-- Helper: Get test_id by name
-- We'll use INSERT...SELECT to link by test_name

-- ── HEMATOLOGY ─────────────────────────────────────────────

-- Hemoglobin (Male)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Male', 'Adult', 13.5, 17.5, 7.0, 20.0, 'g/dL', '13.5 – 17.5 g/dL',
    'Low hemoglobin — possible anemia', 'Elevated hemoglobin — possible polycythemia',
    'Critically low — severe anemia, transfusion may be needed', 'Critically high — risk of hyperviscosity'
FROM lab_tests WHERE test_name = 'Hemoglobin';

-- Hemoglobin (Female)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Female', 'Adult', 12.0, 15.5, 7.0, 18.0, 'g/dL', '12.0 – 15.5 g/dL',
    'Low hemoglobin — possible anemia', 'Elevated hemoglobin — possible polycythemia',
    'Critically low — severe anemia, transfusion may be needed', 'Critically high — risk of hyperviscosity'
FROM lab_tests WHERE test_name = 'Hemoglobin';

-- Hemoglobin (Child)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Child', 11.0, 14.5, 6.0, 18.0, 'g/dL', '11.0 – 14.5 g/dL',
    'Low hemoglobin for age', 'Elevated hemoglobin for age',
    'Critically low — pediatric emergency', 'Critically high for age'
FROM lab_tests WHERE test_name = 'Hemoglobin';

-- CBC (WBC Count as primary parameter)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 4.5, 11.0, 2.0, 30.0, '10^3/uL', '4.5 – 11.0 x10^3/uL',
    'Low WBC — possible leukopenia', 'High WBC — possible infection or leukocytosis',
    'Critically low — severe leukopenia, infection risk', 'Critically high — possible leukemia'
FROM lab_tests WHERE test_name = 'Complete Blood Count (CBC)';

-- ESR (Male)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Male', 'Adult', 0, 15, NULL, 100, 'mm/hr', '0 – 15 mm/hr',
    'Normal', 'Elevated ESR — possible inflammation or infection',
    NULL, 'Critically elevated — investigate for malignancy or severe infection'
FROM lab_tests WHERE test_name = 'ESR';

-- ESR (Female)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Female', 'Adult', 0, 20, NULL, 100, 'mm/hr', '0 – 20 mm/hr',
    'Normal', 'Elevated ESR — possible inflammation or infection',
    NULL, 'Critically elevated — investigate for malignancy or severe infection'
FROM lab_tests WHERE test_name = 'ESR';

-- ── BIOCHEMISTRY ───────────────────────────────────────────

-- Fasting Blood Sugar
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 70, 100, 40, 400, 'mg/dL', '70 – 100 mg/dL',
    'Low blood sugar — possible hypoglycemia', 'Elevated fasting glucose — pre-diabetes or diabetes',
    'Critically low — hypoglycemic emergency', 'Critically high — diabetic emergency'
FROM lab_tests WHERE test_name = 'Fasting Blood Sugar';

-- Fasting Blood Sugar (Child)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Child', 60, 100, 30, 400, 'mg/dL', '60 – 100 mg/dL',
    'Low blood sugar for age', 'Elevated glucose for age',
    'Critically low — pediatric hypoglycemic emergency', 'Critically high — diabetic emergency'
FROM lab_tests WHERE test_name = 'Fasting Blood Sugar';

-- Post Prandial Blood Sugar
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 70, 140, 40, 500, 'mg/dL', '70 – 140 mg/dL',
    'Low post-meal glucose', 'Elevated post-meal glucose — possible diabetes',
    'Critically low — hypoglycemic emergency', 'Critically high — uncontrolled diabetes'
FROM lab_tests WHERE test_name = 'Post Prandial Blood Sugar';

-- HbA1c
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 4.0, 5.6, NULL, 14.0, '%', '4.0 – 5.6%',
    'Normal', 'Elevated HbA1c — poor glycemic control',
    NULL, 'Critically high — severe uncontrolled diabetes'
FROM lab_tests WHERE test_name = 'HbA1c';

-- Urine Routine (pH as reference)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 4.5, 8.0, NULL, NULL, 'pH', '4.5 – 8.0 pH',
    'Acidic urine', 'Alkaline urine',
    NULL, NULL
FROM lab_tests WHERE test_name = 'Urine Routine';

-- ── THYROID ────────────────────────────────────────────────

-- TSH (primary marker in Thyroid Profile)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 0.4, 4.0, 0.01, 50.0, 'mIU/L', '0.4 – 4.0 mIU/L (TSH)',
    'Low TSH — possible hyperthyroidism', 'High TSH — possible hypothyroidism',
    'Critically low TSH — thyroid storm risk', 'Critically high TSH — severe hypothyroidism'
FROM lab_tests WHERE test_name = 'Thyroid Profile (T3, T4, TSH)';

-- ── LIVER FUNCTION ─────────────────────────────────────────

-- LFT (SGPT/ALT as primary marker)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 7, 56, NULL, 1000, 'U/L', '7 – 56 U/L (ALT/SGPT)',
    'Normal', 'Elevated ALT — possible liver damage',
    NULL, 'Critically high — acute liver injury'
FROM lab_tests WHERE test_name = 'Liver Function Test (LFT)';

-- ── KIDNEY FUNCTION ────────────────────────────────────────

-- KFT (Creatinine as primary marker, Male)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Male', 'Adult', 0.7, 1.3, NULL, 10.0, 'mg/dL', '0.7 – 1.3 mg/dL (Creatinine)',
    'Normal', 'Elevated creatinine — possible kidney impairment',
    NULL, 'Critically high — possible renal failure'
FROM lab_tests WHERE test_name = 'Kidney Function Test (KFT)';

-- KFT (Creatinine, Female)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'Female', 'Adult', 0.6, 1.1, NULL, 10.0, 'mg/dL', '0.6 – 1.1 mg/dL (Creatinine)',
    'Normal', 'Elevated creatinine — possible kidney impairment',
    NULL, 'Critically high — possible renal failure'
FROM lab_tests WHERE test_name = 'Kidney Function Test (KFT)';

-- ── LIPID PROFILE ──────────────────────────────────────────

-- Lipid Profile (Total Cholesterol as primary)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 0, 200, NULL, 400, 'mg/dL', '< 200 mg/dL (Total Cholesterol)',
    'Normal', 'Elevated cholesterol — cardiovascular risk',
    NULL, 'Critically high — severe hypercholesterolemia'
FROM lab_tests WHERE test_name = 'Lipid Profile';

-- ── IMMUNOLOGY ─────────────────────────────────────────────

-- Widal Test (Titer)
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 0, 80, NULL, 320, 'Titer', '< 1:80 (Negative)',
    'Normal — no significant titer', 'Elevated titer — suggestive of typhoid infection',
    NULL, 'High titer — active typhoid infection'
FROM lab_tests WHERE test_name = 'Widal Test';

-- Dengue NS1
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 0, 0.9, NULL, NULL, 'Index', '< 0.9 (Negative)',
    'Negative — no dengue antigen detected', 'Positive — dengue NS1 antigen detected',
    NULL, NULL
FROM lab_tests WHERE test_name = 'Dengue NS1 Antigen';

-- HIV Screening
INSERT INTO lab_test_ranges (test_id, gender, age_group, normal_min, normal_max, low_critical, high_critical, unit, display_range, remark_low, remark_high, remark_critical_low, remark_critical_high)
SELECT test_id, 'All', 'Adult', 0, 0.9, NULL, NULL, 'S/CO', '< 0.9 (Non-Reactive)',
    'Non-reactive', 'Reactive — confirmatory test required',
    NULL, NULL
FROM lab_tests WHERE test_name = 'HIV Screening';

-- ── MICROBIOLOGY ───────────────────────────────────────────

-- Blood Culture (qualitative - no numeric range)
-- Urine Culture (qualitative - no numeric range)
-- These are qualitative tests; we still insert with NULL ranges for the system to handle

-- ── RADIOLOGY ──────────────────────────────────────────────
-- ECG, X-Ray, Ultrasound are qualitative - no numeric reference ranges

-- ── PATHOLOGY ──────────────────────────────────────────────
-- Stool Routine, Pap Smear are qualitative

-- Blood Group is categorical - no numeric range
