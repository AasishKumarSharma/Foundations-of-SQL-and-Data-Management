-- =============================================================================
-- Exercise 2: Inserting Data (DML)
-- Topic: INSERT, multi-row values, explicit vs generated IDs
-- =============================================================================

-- -------------------------
-- Insert students
-- -------------------------
INSERT INTO training.student (full_name, program, enrollment_year, email)
VALUES
  ('Alice Schmidt', 'Computer Science', 2023, 'alice@uni.edu'),
  ('Bob Meier',     'Data Science',     2022, 'bob@uni.edu'),
  ('Clara Weber',   'Computer Science', 2023, 'clara@uni.edu'),
  ('David Klein',   'Mathematics',      2021, 'david@uni.edu');

-- -------------------------
-- Insert courses
-- -------------------------
INSERT INTO training.course (title, credits)
VALUES
  ('SQL Foundations',   5),
  ('Data Modeling',     4),
  ('Database Systems',  6),
  ('Machine Learning',  5);

-- -------------------------
-- Insert enrollments
-- Note: We use explicit IDs here for clarity.
--       In practice the database generates them.
-- -------------------------
INSERT INTO training.enrollment (student_id, course_id, grade)
VALUES
  (1, 1, 'A'),   -- Alice  → SQL Foundations
  (1, 2, 'B'),   -- Alice  → Data Modeling
  (2, 1, 'A'),   -- Bob    → SQL Foundations
  (2, 3, 'B'),   -- Bob    → Database Systems
  (3, 1, 'A'),   -- Clara  → SQL Foundations
  (3, 4, 'A'),   -- Clara  → Machine Learning
  (4, 2, NULL),  -- David  → Data Modeling  (no grade yet)
  (4, 3, 'C');   -- David  → Database Systems

-- Verify
SELECT * FROM training.student;
SELECT * FROM training.course;
SELECT * FROM training.enrollment;
