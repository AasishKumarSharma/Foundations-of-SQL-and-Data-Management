-- =============================================================================
-- Exercise 3: Basic Queries (SELECT)
-- Topic: SELECT, WHERE, ORDER BY, filtering
-- =============================================================================

-- Query 1: Find all Computer Science students
SELECT full_name, enrollment_year, email
FROM training.student
WHERE program = 'Computer Science'
ORDER BY full_name;

-- Query 2: Find students who enrolled after 2021
SELECT full_name, program, enrollment_year
FROM training.student
WHERE enrollment_year > 2021
ORDER BY enrollment_year DESC, full_name;

-- -------------------------------------------------------
-- Try it yourself:
--   1. List all students without any WHERE clause. What changes?
--   2. Find students in the 'Data Science' program.
--   3. Find students whose email ends with '@uni.edu'.
--      Hint: use LIKE '%pattern'
-- -------------------------------------------------------
