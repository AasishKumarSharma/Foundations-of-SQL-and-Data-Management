-- =============================================================================
-- Exercise 6: Sub-Queries
-- Topic: IN, EXISTS, correlated sub-queries
-- =============================================================================

-- Query 8a: Find students enrolled in 'SQL Foundations' — using IN
SELECT full_name, program
FROM training.student
WHERE student_id IN (
  SELECT e.student_id
  FROM training.enrollment e
  JOIN training.course c ON e.course_id = c.course_id
  WHERE c.title = 'SQL Foundations'
);

-- Query 8b: Same result using EXISTS (often more efficient)
SELECT s.full_name, s.program
FROM training.student s
WHERE EXISTS (
  SELECT 1
  FROM training.enrollment e
  JOIN training.course c ON e.course_id = c.course_id
  WHERE e.student_id = s.student_id
    AND c.title = 'SQL Foundations'
);

-- -------------------------------------------------------
-- Try it yourself:
--   1. Find students who are NOT enrolled in 'SQL Foundations'.
--      Hint: use NOT IN or NOT EXISTS.
--   2. Find courses that have no students enrolled.
--      Hint: use NOT EXISTS against the enrollment table.
-- -------------------------------------------------------
