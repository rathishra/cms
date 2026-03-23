-- ============================================================
-- Consultation Module — Schema Upgrade (Idempotent)
-- ============================================================

CREATE TABLE IF NOT EXISTS consultations (
    consultation_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    symptoms TEXT,
    diagnosis TEXT,
    clinical_notes TEXT,
    follow_up_date DATE NULL,
    follow_up_notes VARCHAR(500) NULL,

    -- Vitals
    blood_pressure VARCHAR(20) NULL,
    temperature DECIMAL(4,1) NULL,
    pulse_rate INT NULL,
    weight DECIMAL(5,1) NULL,
    height DECIMAL(5,1) NULL,
    spo2 INT NULL,
    respiratory_rate INT NULL,

    -- Status
    status ENUM('Draft','Completed') DEFAULT 'Draft',
    completed_at TIMESTAMP NULL,

    -- Billing link
    bill_id INT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    INDEX idx_consult_appt (appointment_id),
    INDEX idx_consult_patient (patient_id),
    INDEX idx_consult_doctor (doctor_id),
    INDEX idx_consult_status (status),
    UNIQUE KEY unique_consult_appt (appointment_id)
);

-- Consultation prescription items (separate from legacy prescriptions table)
CREATE TABLE IF NOT EXISTS consultation_medicines (
    id INT AUTO_INCREMENT PRIMARY KEY,
    consultation_id INT NOT NULL,
    medicine_name VARCHAR(200) NOT NULL,
    dosage VARCHAR(100),
    frequency VARCHAR(100),
    duration VARCHAR(100),
    instructions TEXT,
    FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id) ON DELETE CASCADE,
    INDEX idx_cm_consult (consultation_id)
);

-- ============================================================
-- Done
-- ============================================================
