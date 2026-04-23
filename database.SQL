CREATE TABLE users (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    role_name NVARCHAR(50) NULL,
    name NVARCHAR(150) NULL,
    email NVARCHAR(150) NULL,
    password NVARCHAR(255) NULL,
    email_verified_at DATETIME2 NULL,
    remember_token NVARCHAR(100) NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE patient_profiles (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    user_id BIGINT NULL,
    first_name NVARCHAR(100) NULL,
    middle_name NVARCHAR(100) NULL,
    last_name NVARCHAR(100) NULL,
    sex NVARCHAR(20) NULL,
    birthdate DATE NULL,
    mobile_number NVARCHAR(30) NULL,
    address_line NVARCHAR(255) NULL,
    city NVARCHAR(100) NULL,
    province NVARCHAR(100) NULL,
    emergency_contact_name NVARCHAR(150) NULL,
    emergency_contact_number NVARCHAR(30) NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE specialties (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(150) NULL,
    description NVARCHAR(500) NULL,
    is_active BIT NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE doctor_profiles (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    user_id BIGINT NULL,
    first_name NVARCHAR(100) NULL,
    middle_name NVARCHAR(100) NULL,
    last_name NVARCHAR(100) NULL,
    license_no NVARCHAR(100) NULL,
    specialty_id BIGINT NULL,
    mobile_number NVARCHAR(30) NULL,
    consultation_fee DECIMAL(18,2) NULL,
    bio NVARCHAR(MAX) NULL,
    is_active BIT NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE consultation_requests (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    patient_id BIGINT NULL,
    specialty_id BIGINT NULL,
    assigned_doctor_id BIGINT NULL,
    chief_complaint NVARCHAR(500) NULL,
    symptoms NVARCHAR(MAX) NULL,
    consultation_type NVARCHAR(50) NULL,
    preferred_date DATE NULL,
    preferred_time TIME NULL,
    status NVARCHAR(50) NULL,
    meeting_link NVARCHAR(500) NULL,
    admin_notes NVARCHAR(MAX) NULL,
    doctor_notes NVARCHAR(MAX) NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE consultation_attachments (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    consultation_request_id BIGINT NULL,
    file_name NVARCHAR(255) NULL,
    file_path NVARCHAR(500) NULL,
    file_type NVARCHAR(100) NULL,
    uploaded_at DATETIME2 NULL
);

CREATE TABLE doctor_schedules (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    doctor_id BIGINT NULL,
    available_date DATE NULL,
    start_time TIME NULL,
    end_time TIME NULL,
    status NVARCHAR(50) NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE consultations (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    consultation_request_id BIGINT NULL,
    patient_id BIGINT NULL,
    doctor_id BIGINT NULL,
    consultation_date DATE NULL,
    consultation_time TIME NULL,
    consultation_mode NVARCHAR(50) NULL,
    meeting_link NVARCHAR(500) NULL,
    status NVARCHAR(50) NULL,
    started_at DATETIME2 NULL,
    ended_at DATETIME2 NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE consultation_notes (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    consultation_id BIGINT NULL,
    subjective_notes NVARCHAR(MAX) NULL,
    objective_notes NVARCHAR(MAX) NULL,
    assessment NVARCHAR(MAX) NULL,
    treatment_plan NVARCHAR(MAX) NULL,
    prescription NVARCHAR(MAX) NULL,
    additional_instructions NVARCHAR(MAX) NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);

CREATE TABLE notifications (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    user_id BIGINT NULL,
    title NVARCHAR(255) NULL,
    message NVARCHAR(MAX) NULL,
    notification_type NVARCHAR(50) NULL,
    is_read BIT NULL,
    created_at DATETIME2 NULL,
    updated_at DATETIME2 NULL
);