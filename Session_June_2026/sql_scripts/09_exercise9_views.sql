-- =============================================================================
-- Exercise 9: Views (Reusable Queries)
-- Topic: CREATE VIEW, querying views, dropping views
-- =============================================================================

-- Create a view that joins all three tables for easy access
CREATE VIEW training.v_student_enrollments AS
SELECT
  s.student_id,
  s.full_name,
  s.program,
  c.title       AS course_title,
  c.credits,
  e.grade,
  e.enrolled_at
FROM training.student s
JOIN training.enrollment e ON s.student_id = e.student_id
JOIN training.course     c ON e.course_id  = c.course_id;

-- Query the view — just like a table
SELECT *
FROM training.v_student_enrollments
WHERE program = 'Computer Science'
ORDER BY full_name, course_title;

-- Query 2: Use the view to find total credits per student
SELECT
  full_name,
  program,
  COUNT(*)     AS courses_taken,
  SUM(credits) AS total_credits
FROM training.v_student_enrollments
GROUP BY student_id, full_name, program
ORDER BY total_credits DESC;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Create a view training.v_course_stats that shows
--      each course with its enrollment count and average grade.
--   2. To modify a view in PostgreSQL use:
--        CREATE OR REPLACE VIEW ...
--      Update v_student_enrollments to also include the
--      student's email column.
-- -------------------------------------------------------

-- Clean up (uncomment to drop):
-- DROP VIEW IF EXISTS training.v_student_enrollments;
