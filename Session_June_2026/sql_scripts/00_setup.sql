-- =============================================================================
-- GWDG SQL Fundamentals Course — Database Setup
-- Run this file once as a PostgreSQL superuser before the exercises.
--
--   sudo -u postgres psql -f 00_setup.sql
-- =============================================================================

-- Create the course database
CREATE DATABASE sql_course;

-- Connect to it, then enable pgvector
\c sql_course

CREATE EXTENSION IF NOT EXISTS vector;

-- Confirm
SELECT extname, extversion FROM pg_extension WHERE extname = 'vector';

-- =============================================================================
-- Optional: create a dedicated course user so students do not need superuser
-- =============================================================================
-- CREATE USER course_user WITH PASSWORD 'course2026';
-- GRANT ALL PRIVILEGES ON DATABASE sql_course TO course_user;
-- \c sql_course
-- GRANT ALL ON SCHEMA public TO course_user;
-- GRANT ALL ON SCHEMA training TO course_user;   -- run after Exercise 1 creates it
