# Clinic Management System - User Manual

## Table of Contents

1. [System Overview](#1-system-overview)
2. [Installation & Setup](#2-installation--setup)
3. [Login Credentials](#3-login-credentials)
4. [User Roles & Permissions](#4-user-roles--permissions)
5. [Admin Guide](#5-admin-guide)
6. [Doctor Guide](#6-doctor-guide)
7. [Receptionist Guide](#7-receptionist-guide)
8. [Module Reference](#8-module-reference)
9. [Technical Details](#9-technical-details)

---

## 1. System Overview

The **Clinic Management System** is an enterprise-grade, web-based application for managing clinical operations end-to-end. Built with PHP and MySQL on the XAMPP stack, it provides role-based dashboards, patient management, appointment scheduling, consultation workflows, prescriptions, pharmacy/inventory, billing, lab tests, and comprehensive reporting.

### Key Features
- **Role-Based Access Control (RBAC)** with granular permissions across 12 modules
- **Three Role-Specific Dashboards** (Admin, Doctor, Reception) with real-time KPIs
- **Full Patient Lifecycle** from registration to billing and follow-up
- **Smart Prescription System** with quick templates (Fever, Cold, Pain, Infection) and refill support
- **Pharmacy Inventory** with stock alerts, expiry tracking, and reorder levels
- **Appointment Queue Management** with walk-in support, check-in tracking, and token numbers
- **Follow-up Reminder System** across all roles
- **Lab Test Management** with category, sample types, normal ranges, and turnaround times
- **Billing & Payments** with itemized invoices and payment tracking
- **Reports & Analytics** with charts (revenue, appointments, doctor performance, daily summary)
- **Audit Logging** for all critical operations
- **CSRF & XSS Protection** on all forms

### Technology Stack
| Component       | Technology                        |
|-----------------|-----------------------------------|
| Backend         | PHP 8.x (Procedural + MySQLi OOP) |
| Database        | MySQL / MariaDB                   |
| Frontend        | HTML5, CSS3, JavaScript           |
| CSS Framework   | Bootstrap 5                       |
| Icons           | Font Awesome 6                    |
| Charts          | Chart.js                          |
| Server          | Apache (XAMPP)                     |

---

## 2. Installation & Setup

### Prerequisites
- XAMPP (Apache + MySQL) installed
- PHP 8.0 or higher
- MySQL 5.7+ or MariaDB 10.x+

### Steps

1. **Place project files** in your XAMPP htdocs directory:
   ```
   D:\xampp\htdocs\clinic-management-system\
   ```

2. **Start XAMPP** services (Apache + MySQL)

3. **Create the database:**
   - Open phpMyAdmin at `http://localhost/phpmyadmin`
   - Create a new database named: `clinic_system`
   - Import `schema.sql` from the project root
   - Run all schema upgrade files in order:
     - `schema_patient_upgrade.sql`
     - `schema_doctor_upgrade.sql`
     - `schema_doctor_login.sql`
     - `schema_appointment_upgrade.sql`
     - `schema_consultation_upgrade.sql`
     - `schema_billing_upgrade.sql`
     - `schema_enterprise_upgrade.sql`
     - `schema_modules_upgrade.sql`

4. **Access the system:**
   ```
   http://localhost/clinic-management-system/
   ```

5. **Login** with the admin credentials below.

---

## 3. Login Credentials

### Default User Accounts

| Username       | Password       | Role        | Access Level               |
|---------------|----------------|-------------|----------------------------|
| `admin`       | `admin123`     | Admin       | Full system access          |
| `doctor1`     | `doctor123`    | Doctor      | Doctor features (no linked profile) |
| `dr.suruthi`  | `doctor123`    | Doctor      | Full doctor features (linked to Dr. Suruthi profile) |
| `reception1`  | `reception123` | Reception   | Front desk operations       |

### Login URL
```
http://localhost/clinic-management-system/auth/login.php
```

> **Note:** The system auto-routes each role to their dedicated dashboard after login. Sessions expire after 30 minutes of inactivity.

---

## 4. User Roles & Permissions

### Role Overview

| Role        | Description                          | Dashboard             |
|-------------|--------------------------------------|-----------------------|
| Admin       | Full system access to all modules     | Admin Dashboard       |
| Doctor      | Clinical features for patient care    | Doctor Dashboard      |
| Reception   | Front desk and scheduling operations  | Reception Dashboard   |
| Pharmacist  | Pharmacy and billing access           | Admin Dashboard       |

### Detailed Permission Matrix

| Module         | Admin | Doctor | Reception | Pharmacist |
|----------------|-------|--------|-----------|------------|
| Patients       | CRUD  | CRUD   | CRUD      | View       |
| Appointments   | CRUD  | CRUD   | CRUD      | --         |
| Doctors        | CRUD  | --     | --        | --         |
| Prescriptions  | CRUD  | CRUD   | --        | --         |
| Lab Tests      | CRUD  | CRUD   | --        | --         |
| Pharmacy       | CRUD  | --     | --        | CRUD       |
| Billing        | CRUD  | --     | View+Add  | CRUD       |
| Payments       | CRUD  | --     | View+Add  | --         |
| Reports        | CRUD  | CRUD   | --        | --         |
| Staff          | CRUD  | --     | --        | --         |
| Branches       | CRUD  | --     | --        | --         |
| Users          | CRUD  | --     | --        | --         |

*CRUD = Create, Read, Update, Delete*

---

## 5. Admin Guide

### 5.1 Admin Dashboard

After login, the Admin Dashboard displays:

**KPI Cards:**
- Total Patients
- Active Doctors
- Total Appointments (with today's count)
- Total Revenue

**Charts:**
- Appointment Trends (toggle: Week / Month / Year)
- Appointments by Status (doughnut chart)

**Widgets:**
- Recent Appointments (last 5)
- New Patients (last 5)

**Quick Actions:** New Patient, New Appointment

---

### 5.2 Patient Management

**Navigation:** Clinical > Patients

**Features:**
- **List View:** Searchable, sortable table with patient ID, name, gender, age, mobile, status
- **Add Patient:** Register with name, gender, DOB, mobile, email, blood group, address, medical history
- **View Patient:** Complete profile with timeline, documents, notes, appointment history
- **Edit Patient:** Update any patient information
- **Bulk Actions:** Activate, deactivate, or delete multiple patients
- **Document Upload:** Attach medical documents to patient records
- **Patient Notes:** Add clinical notes to patient profiles

---

### 5.3 Appointment Management

**Navigation:** Clinical > Appointments

**Features:**
- **List View:** Filter by date, doctor, status, department; search by patient name
- **Add Appointment:** Select patient, doctor, date, time, priority, visit type, reason
- **Status Workflow:** Scheduled > Checked-in > In Consultation > Completed (or Cancelled/No-Show)
- **Walk-in Registration:** Quick form for unscheduled patients (Clinical > Walk-in for Reception)
- **Follow-up Tracking:** View and manage follow-up appointments (Clinical > Follow-ups)
- **Calendar View:** Visual calendar of all appointments

---

### 5.4 Doctor Management

**Navigation:** Clinical > Doctors

**Features:**
- **List View:** All doctors with name, specialization, department, mobile, status
- **Add Doctor:** Personal details, specialization, qualification, department, schedule setup
- **View Doctor:** Profile card, schedule, leave history, appointment stats
- **Schedule Management:** Set weekly availability (day, start time, end time, max patients)
- **Leave Management:** Apply/approve/reject doctor leave requests

---

### 5.5 Prescription Management

**Navigation:** Clinical > Prescriptions

**Features:**
- **New Prescription:** Select patient and doctor, enter diagnosis, add medicines with:
  - Medicine name (autocomplete from pharmacy inventory)
  - Dosage (e.g., 500mg)
  - Frequency (Once/Twice/Thrice Daily, Every 6/8 Hours, Before/After Meals, SOS, etc.)
  - Duration (e.g., 7 days)
  - Quantity
  - Instructions
- **Quick Templates:** One-click templates for common conditions:
  - **Fever:** Paracetamol 500mg (Thrice Daily, 3 days)
  - **Cold:** Cetirizine 10mg + Ambroxol Syrup
  - **Pain:** Ibuprofen 400mg + Pantoprazole 40mg
  - **Infection:** Amoxicillin 500mg + Paracetamol 500mg
- **Refill:** Copy medicines from a previous prescription with one click
- **View/Print:** Professional print layout with clinic header, Rx symbol, doctor signature
- **Edit:** Modify any prescription details

---

### 5.6 Pharmacy / Medicine Inventory

**Navigation:** Pharmacy > Medicines

**Features:**
- **Dashboard KPIs:** Total Medicines, Low Stock, Expired, Inventory Value
- **Filters:** Category (Tablet/Capsule/Syrup/etc.), Stock Status (Low/Out/Expiring/Expired), Search
- **Add Medicine:** Two-section form:
  - *Medicine Details:* Name, Generic Name, Category, Unit, Manufacturer, HSN Code
  - *Stock & Pricing:* Purchase Price, Selling Price, Stock Quantity, Reorder Level, Batch Number, Expiry Date
- **Stock Alerts:**
  - Green badge = Adequate stock
  - Amber badge = Low stock (at or below reorder level)
  - Red badge = Out of stock
  - Red expiry date = Expired
  - Amber expiry date = Expiring within 30 days
- **Export:** Download medicine list as CSV

---

### 5.7 Lab Test Management

**Navigation:** Clinical > Lab Tests (for test records) | Administration > Lab Test Masters (for test catalog)

**Lab Test Masters Features:**
- **Add Test:** Test Name, Category (Hematology/Biochemistry/Microbiology/Radiology/Pathology/Immunology), Sample Type (Blood/Urine/Stool/Swab), Price, Normal Range, Unit, TAT (turnaround time in hours), Description
- **Color-coded Category Badges**
- **Edit/Delete** with usage protection (cannot delete tests with existing records)

**Patient Lab Tests:**
- Order tests for patients
- Record results
- Track status (Ordered > In Progress > Completed)

---

### 5.8 Billing & Payments

**Navigation:** Management > Billing | Management > Payments

**Billing Features:**
- **Create Bill:** Select patient, add line items (consultation fees, procedures, lab tests, medicines), apply discounts
- **View Bill:** Itemized invoice with totals
- **Bill Status:** Pending > Partially Paid > Paid

**Payment Features:**
- **Record Payment:** Against a bill, with payment method (Cash/Card/UPI/Bank Transfer), amount, reference number
- **Payment History:** Searchable list with filters

---

### 5.9 Reports & Analytics

**Navigation:** Management > Reports

**5 Report Tabs:**
1. **Revenue Report:** Monthly billed vs collected amounts (bar chart)
2. **Appointment Report:** Appointments by doctor (table + chart)
3. **Patient Report:** Monthly new patients by gender
4. **Doctor Performance:** Completion rate, revenue per doctor with progress bars
5. **Daily Summary:** 30-day breakdown with today highlighted

Each tab supports CSV export.

---

### 5.10 Staff Management

**Navigation:** Administration > Staff

**Features:**
- **Dashboard KPIs:** Total Staff, Active, Inactive, New This Month
- **Filters:** Role, Status, Department, Search
- **Add Staff (4-section form):**
  - *Personal:* Name, Gender, DOB, Mobile, Email, Address
  - *Employment:* Role, Department, Joining Date, Salary, Status, Employee ID (auto: STF-XXXX)
  - *Emergency Contact:* Name, Phone, Relationship
  - *Additional:* Qualification, ID Proof Number, Notes
- **View Profile:** Avatar with initials, personal info grid, employment details
- **Soft Delete:** Toggle Active/Inactive (no permanent deletion)

---

### 5.11 Masters (Departments & Services)

**Navigation:** Administration > Departments | Administration > Services

**Departments:**
- Inline CRUD (add/edit form + table on same page)
- Fields: Department Name, Description, Status (Active/Inactive)
- Shows count of doctors assigned to each department
- Delete protection: Cannot delete departments with assigned doctors

**Services:**
- Inline CRUD
- Fields: Service Name, Category (Consultation/Procedure/Lab/Pharmacy/Other), Price, Description, Status
- Color-coded category badges
- Used when creating bill items

---

### 5.12 User & Role Management

**Navigation:** Administration > Users | Administration > Roles & Permissions

**Users:**
- Create user accounts with username, password, role assignment
- Link doctor accounts to doctor profiles (for Doctor role)
- Activate/deactivate user accounts

**Roles & Permissions:**
- Create custom roles
- Clone existing roles
- Assign granular permissions per module (view, add, edit, delete)
- 12 permission modules with 48 total permissions

---

### 5.13 User Profile & Settings

**Access:** Click avatar dropdown (top-right) > Profile / Settings

**Profile Page:**
- View personal information (username, role, user ID, status, member since)
- Change password (requires current password verification)
- View recent activity log

**Settings Page (Admin only):**
- Clinic Settings: Name, Phone, Email, Address (displayed on prescription printouts)
- Personal Preferences: View current theme, role, session info

---

### 5.14 Branch Management

**Navigation:** Administration > Branches

- Add/edit clinic branch locations
- Branch name, address, phone, email, status

---

## 6. Doctor Guide

### 6.1 Doctor Dashboard

After login, doctors see their dedicated dashboard with:

**KPI Cards:**
- Today's Appointments
- Waiting (Checked-in patients)
- In Consultation
- Completed Today
- My Total Patients
- This Month's Revenue

**Main Widgets:**
- **Patient Queue:** Live queue with token numbers, patient names, appointment time, status, and action buttons (Start/Continue Consultation)
- **Completed Today:** Table of finished consultations
- **Upcoming Week Calendar:** Next 7 days at a glance
- **Follow-up Reminders:** Patients due for follow-up in the next 14 days

### 6.2 Daily Workflow

1. **Login** > View Patient Queue on Dashboard
2. **Review queue** - patients appear as Scheduled, then Checked-in (by reception)
3. **Start Consultation** - click the action button to open the consultation form
4. **During Consultation:**
   - Record findings, symptoms, vitals
   - Write prescriptions (with templates for common conditions)
   - Order lab tests
   - Schedule follow-up appointments
5. **Complete Consultation** - status updates automatically
6. **End of day** - review completed patients and follow-up reminders

### 6.3 My Practice Menu

| Menu Item       | Purpose                                        |
|----------------|-------------------------------------------------|
| My Appointments | View/manage your appointments only              |
| Follow-ups      | Track overdue and upcoming follow-up patients   |
| My Schedule     | View/edit weekly availability schedule           |
| My Leave        | Apply for leave, view leave history              |
| Prescriptions   | Create/edit/view prescriptions (auto-filtered)   |
| Lab Tests       | Order and review lab test results                |
| My Profile      | View doctor profile (linked from doctor module)  |

### 6.4 Prescriptions (Doctor)

Doctors can create prescriptions with auto-filled doctor selection:

1. Select Patient
2. Enter Diagnosis
3. Add Medicines:
   - Type medicine name (autocompletes from pharmacy inventory)
   - Set dosage, frequency, duration, quantity, instructions
   - Or click a **Quick Template** button (Fever/Cold/Pain/Infection)
4. Add optional notes
5. Click "Create Prescription"
6. View/print the prescription with professional layout
7. Use "Refill" button to copy medicines from a previous prescription

---

## 7. Receptionist Guide

### 7.1 Reception Dashboard

After login, receptionists see their front desk dashboard:

**KPI Cards:**
- Today's Appointments
- Checked-in
- Waiting (Scheduled)
- In Consultation
- Completed
- Follow-ups (next 7 days)

**Main Widgets:**
- **Today's Queue:** Active appointments with Check-in action buttons
- **Completed Today:** Table of finished appointments
- **Follow-up Reminders:** Patients due for follow-up with "Book" action links

**Quick Actions:** Register Patient, Book Appointment, Walk-in Registration, All Appointments, Billing

### 7.2 Daily Workflow

1. **Login** > Review Today's Queue
2. **Check-in arriving patients** - click the Check-in button when patient arrives
3. **Register walk-in patients:**
   - Search for existing patient or enter new patient details
   - Select doctor and priority
   - System auto-assigns token number
4. **Book new appointments** for future dates
5. **Handle follow-ups** - contact patients due for follow-up and book appointments
6. **Process billing** - create bills and record payments after consultations
7. **End of day** - review completed appointments and pending follow-ups

### 7.3 Front Desk Menu

| Menu Item    | Purpose                                     |
|-------------|----------------------------------------------|
| Patients     | Register, search, view patient records        |
| Appointments | Book, reschedule, cancel appointments         |
| Walk-in      | Quick registration for unscheduled patients   |
| Follow-ups   | Track and book follow-up appointments         |
| Billing      | Create and view bills                         |
| Payments     | Record and view payments                      |

### 7.4 Walk-in Registration

1. Navigate to Front Desk > Walk-in
2. **Search existing patient** by name/mobile or **create new patient** (name, mobile, gender)
3. Select Doctor
4. Set Priority (Normal/Urgent/Emergency)
5. Enter reason for visit
6. Submit - system creates appointment with auto-assigned token number
7. Patient appears in queue with "Walk-in" visit type badge

---

## 8. Module Reference

### Complete Module List

| Module              | URL Path                                    | Roles          |
|---------------------|---------------------------------------------|----------------|
| Dashboard (Admin)   | `/dashboard/dashboard.php`                   | Admin          |
| Dashboard (Doctor)  | `/dashboard/doctor_dashboard.php`            | Doctor         |
| Dashboard (Reception)| `/dashboard/reception_dashboard.php`        | Reception      |
| Patient List        | `/modules/patients/list_patients.php`        | Admin, Doctor, Reception |
| Add Patient         | `/modules/patients/add_patient.php`          | Admin, Doctor, Reception |
| View Patient        | `/modules/patients/view_patient.php?id=X`    | Admin, Doctor, Reception |
| Appointment List    | `/modules/appointments/list_appointments.php`| All            |
| Add Appointment     | `/modules/appointments/add_appointment.php`  | All            |
| Walk-in             | `/modules/appointments/walkin.php`           | Admin, Reception |
| Follow-ups          | `/modules/appointments/followups.php`        | All            |
| Calendar            | `/modules/appointments/calendar.php`         | All            |
| Doctor List         | `/modules/doctors/list_doctor.php`           | Admin          |
| Doctor Schedule     | `/modules/doctors/schedule.php?id=X`         | Admin, Doctor  |
| Doctor Leave        | `/modules/doctors/manage_leave.php?id=X`     | Admin, Doctor  |
| Prescription List   | `/modules/prescriptions/list_prescriptions.php`| Admin, Doctor |
| Add Prescription    | `/modules/prescriptions/add_prescription.php`| Admin, Doctor  |
| View Prescription   | `/modules/prescriptions/view_prescription.php?id=X`| Admin, Doctor |
| Medicine List       | `/modules/pharmacy/list_medicines.php`       | Admin, Pharmacist |
| Add Medicine        | `/modules/pharmacy/add_medicine.php`         | Admin, Pharmacist |
| Lab Test List       | `/modules/lab/list_lab_tests.php`            | Admin, Doctor  |
| Lab Test Masters    | `/modules/lab/manage_tests.php`              | Admin          |
| Bill List           | `/modules/billing/list_bills.php`            | Admin, Reception |
| Add Bill            | `/modules/billing/add_bill.php`              | Admin, Reception |
| Payment List        | `/modules/payments/list_payments.php`        | Admin, Reception |
| Reports             | `/modules/reports/reports.php`               | Admin, Doctor  |
| Staff List          | `/modules/staff/list_staff.php`              | Admin          |
| User List           | `/modules/users/list_users.php`              | Admin          |
| Roles & Permissions | `/modules/users/roles.php`                   | Admin          |
| Profile             | `/modules/users/profile.php`                 | All            |
| Settings            | `/modules/users/settings.php`                | All (Admin for clinic settings) |
| Departments         | `/modules/masters/departments.php`           | Admin          |
| Services            | `/modules/masters/services.php`              | Admin          |
| Branches            | `/modules/branches/list_branches.php`        | Admin          |
| Consultation        | `/modules/consultation/consultation.php`     | Doctor         |

---

## 9. Technical Details

### Database Schema (32 Tables)

| Table                  | Purpose                                    |
|------------------------|--------------------------------------------|
| users                  | User accounts and authentication            |
| roles                  | Role definitions                            |
| permissions            | Permission catalog (48 permissions)         |
| role_permissions       | Role-permission mapping                     |
| patients               | Patient demographics and medical info       |
| doctors                | Doctor profiles, specialization, schedule    |
| doctor_schedule        | Weekly availability slots                   |
| doctor_leave           | Leave applications and approvals            |
| doctor_documents       | Doctor credential uploads                   |
| appointments           | Appointment bookings and status             |
| appointment_status_log | Status change audit trail                   |
| consultations          | Consultation records during appointments    |
| consultation_medicines | Medicines prescribed during consultation    |
| prescriptions          | Standalone prescription records             |
| prescription_medicines | Medicines in each prescription              |
| lab_tests              | Lab test catalog (master)                   |
| patient_lab_tests      | Patient lab test orders and results         |
| medicines              | Pharmacy inventory                          |
| bills                  | Patient billing records                     |
| bill_items             | Line items in each bill                     |
| payments               | Payment records against bills               |
| staff                  | Staff member records                        |
| branches               | Clinic branch locations                     |
| departments            | Clinical departments                        |
| services               | Service catalog with pricing                |
| settings               | System settings (key-value store)           |
| patient_documents      | Uploaded patient documents                  |
| patient_notes          | Clinical notes on patients                  |
| patient_timeline       | Patient activity timeline                   |
| medical_history        | Patient medical history records             |
| audit_logs             | System-wide audit trail                     |
| clinics                | Clinic information                          |

### Security Features

| Feature                  | Implementation                              |
|--------------------------|---------------------------------------------|
| Authentication           | bcrypt password hashing (PASSWORD_DEFAULT)   |
| Session Management       | PHP sessions with 30-min timeout, ID regeneration |
| CSRF Protection          | Token-based validation on all POST forms     |
| XSS Protection           | `e()` function (htmlspecialchars) on all output |
| SQL Injection Prevention | MySQLi prepared statements with bind_param   |
| Access Control           | Role-based + permission-based guards         |
| Audit Logging            | `auditLog()` tracks all CRUD operations      |
| Input Validation         | Server-side validation on all form inputs    |

### Configuration

Configuration is in `/config/constants.php`:

| Setting          | Default Value              |
|-----------------|----------------------------|
| SITE_NAME       | Clinic Management System    |
| DB_HOST         | localhost                   |
| DB_USER         | root                        |
| DB_PASS         | (empty)                     |
| DB_NAME         | clinic_system               |
| TIMEZONE        | Asia/Kolkata                |
| SESSION_TIMEOUT | 1800 (30 minutes)           |

### File Structure

```
clinic-management-system/
|-- auth/                     # Login, logout, authentication
|-- config/                   # Database config, constants, functions
|-- dashboard/                # Role-specific dashboards
|-- includes/                 # Header, footer, sidebar templates
|-- modules/
|   |-- appointments/         # Appointment CRUD, walk-in, follow-ups
|   |-- patients/             # Patient CRUD, documents, notes
|   |-- doctors/              # Doctor CRUD, schedule, leave
|   |-- prescriptions/        # Prescription CRUD, templates, refill
|   |-- pharmacy/             # Medicine inventory management
|   |-- lab/                  # Lab test orders and masters
|   |-- billing/              # Bill creation and management
|   |-- payments/             # Payment recording
|   |-- consultation/         # Doctor consultation workflow
|   |-- staff/                # Staff management
|   |-- users/                # User accounts, profile, settings
|   |-- branches/             # Branch management
|   |-- masters/              # Departments, services
|   |-- reports/              # Analytics and reporting
|-- assets/
|   |-- css/                  # Stylesheets (style.css)
|   |-- js/                   # JavaScript (app.js)
|   |-- vendor/               # Bootstrap, FontAwesome, Chart.js
|-- uploads/                  # User-uploaded files
|-- api/                      # API endpoints (search, notifications)
|-- schema.sql                # Initial database schema
|-- schema_*_upgrade.sql      # Migration scripts
```

---

**Version:** 2.0 (Enterprise Edition)
**Last Updated:** March 2026
