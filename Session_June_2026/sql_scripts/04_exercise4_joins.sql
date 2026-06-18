-- =============================================================================
-- Exercise 4: Joins (The Heart of Relational)
-- Topic: INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN
-- =============================================================================

-- Query 3: Which students are enrolled in which courses? (INNER JOIN)
SELECT
  s.full_name,
  s.program,
  c.title  AS course_title,
  e.grade
FROM training.enrollment e
INNER JOIN training.student s ON e.student_id = s.student_id
INNER JOIN training.course  c ON e.course_id  = c.course_id
ORDER BY s.full_name, c.title;

-- Query 4: Show ALL students, including those not enrolled (LEFT JOIN)
SELECT
  s.full_name,
  s.program,
  COUNT(e.course_id) AS course_count
FROM training.student s
LEFT OUTER JOIN training.enrollment e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name, s.program
ORDER BY course_count DESC;

-- Query 5: Find students with NO enrollments at all
SELECT s.full_name, s.program
FROM training.student s
LEFT JOIN training.enrollment e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Use a RIGHT JOIN to list all courses, including those
--      with zero enrollments.
--   2. Use a FULL OUTER JOIN between student and enrollment.
--      How many rows do you get vs INNER JOIN? Why?
-- -------------------------------------------------------
