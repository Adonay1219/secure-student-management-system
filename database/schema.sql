
-- 
-- Secure Student Management System (SSMS)
-- Database: secure_student_db
-- DBMS: PostgreSQL 18
-- 

-- 
-- 1. USERS TABLE
-- 
-- 

CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    username VARCHAR(80) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,

    role VARCHAR(20) NOT NULL
        CHECK (role IN ('ADMIN', 'USER')),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_username_not_empty
        CHECK (BTRIM(username) <> ''),

    CONSTRAINT chk_password_hash_not_empty
        CHECK (BTRIM(password_hash) <> '')
);

-- 
CREATE UNIQUE INDEX IF NOT EXISTS idx_users_username
    ON users (LOWER(BTRIM(username)));


-- 
-- 2. STUDENTS TABLE
-- 
-- 

CREATE TABLE IF NOT EXISTS students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    registration_number VARCHAR(50) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,

    gender VARCHAR(30),
    date_of_birth DATE,

    email VARCHAR(255),
    phone VARCHAR(30),

    department VARCHAR(150) NOT NULL,
    enrollment_year SMALLINT NOT NULL,

    academic_status VARCHAR(20) NOT NULL DEFAULT 'Active'
        CHECK (
            academic_status IN (
                'Active',
                'Graduated',
                'Withdrawn',
                'Suspended'
            )
        ),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_registration_number_not_empty
        CHECK (BTRIM(registration_number) <> ''),

    CONSTRAINT chk_first_name_not_empty
        CHECK (BTRIM(first_name) <> ''),

    CONSTRAINT chk_last_name_not_empty
        CHECK (BTRIM(last_name) <> ''),

    CONSTRAINT chk_department_not_empty
        CHECK (BTRIM(department) <> ''),

    CONSTRAINT chk_enrollment_year
        CHECK (enrollment_year >= 1900),

    CONSTRAINT chk_date_of_birth
        CHECK (
            date_of_birth IS NULL
            OR date_of_birth <= CURRENT_DATE
        )
);

-- Registration unique indexes
CREATE UNIQUE INDEX IF NOT EXISTS idx_students_registration_number
    ON students (LOWER(BTRIM(registration_number)));

-- Indexes for common searches and filtering.
CREATE INDEX IF NOT EXISTS idx_students_name
    ON students (last_name, first_name);

CREATE INDEX IF NOT EXISTS idx_students_department
    ON students (department);

CREATE INDEX IF NOT EXISTS idx_students_academic_status
    ON students (academic_status);


-- 
-- 3. AUDIT_LOGS TABLE

-- 

CREATE TABLE IF NOT EXISTS audit_logs (
    log_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id BIGINT,

    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id BIGINT,

    details TEXT,

    result VARCHAR(20) NOT NULL
        CHECK (result IN ('SUCCESS', 'FAILURE')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_user
        FOREIGN KEY (user_id)
        REFERENCES users (user_id)
        ON DELETE SET NULL,

    CONSTRAINT chk_audit_action_not_empty
        CHECK (BTRIM(action) <> ''),

    CONSTRAINT chk_audit_entity_type_not_empty
        CHECK (BTRIM(entity_type) <> '')
);

-- Indexes for audit log searches.
CREATE INDEX IF NOT EXISTS idx_audit_logs_user
    ON audit_logs (user_id);

CREATE INDEX IF NOT EXISTS idx_audit_logs_created_at
    ON audit_logs (created_at);


-- END OF SSMS DATABASE SCHEMA

