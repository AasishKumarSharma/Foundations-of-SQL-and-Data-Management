-- =============================================================================
-- Exercise 5: Aggregation and Grouping
-- Topic: COUNT, AVG, GROUP BY, HAVING
-- =============================================================================

-- Query 6: How many students are in each program?
SELECT
  program,
  COUNT(*)              AS student_count,
  AVG(enrollment_year)  AS avg_year
FROM training.student
GROUP BY program
ORDER BY student_count DESC;

-- Query 7: Which courses have more than 2 enrollments?
SELECT
  c.title,
  COUNT(*) AS enrollment_count
FROM training.enrollment e
JOIN training.course c ON e.course_id = c.course_id
GROUP BY c.course_id, c.title
HAVING COUNT(*) > 2
ORDER BY enrollment_count DESC;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Find the total credits each student has enrolled in.
--      Hint: SUM(c.credits), join all three tables.
--   2. Find programs that have more than 1 student enrolled
--      in at least 2 courses.
-- -------------------------------------------------------
