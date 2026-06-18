-- =============================================================================
-- Exercise 1: Creating the Database Schema (DDL)
-- Topic: CREATE SCHEMA, CREATE TABLE, constraints
-- =============================================================================

-- Create schema (namespace)
CREATE SCHEMA IF NOT EXISTS training;

-- -------------------------
-- Student table
-- -------------------------
CREATE TABLE training.student (
  student_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  full_name       VARCHAR(100) NOT NULL,
  program         VARCHAR(50),
  enrollment_year INTEGER CHECK (enrollment_year >= 2000),
  email           VARCHAR(100) UNIQUE
);

-- -------------------------
-- Course table
-- -------------------------
CREATE TABLE training.course (
  course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title     VARCHAR(100) NOT NULL,
  credits   INTEGER CHECK (credits > 0)
);

-- -------------------------
-- Enrollment junction table
-- -------------------------
CREATE TABLE training.enrollment (
  student_id  INTEGER   NOT NULL,
  course_id   INTEGER   NOT NULL,
  enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  grade       CHAR(2)   CHECK (grade IN ('A', 'B', 'C', 'D', 'F')),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES training.student(student_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id)  REFERENCES training.course(course_id)   ON DELETE CASCADE
);

-- Verify tables were created
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'training'
ORDER BY table_name;
