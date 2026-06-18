-- =============================================================================
-- Exercise 7: Common Table Expressions (CTEs)
-- Topic: WITH clause, readable multi-step queries
-- =============================================================================

-- Query 9: Find top-performing students (GPA >= 3.0 = B average)
WITH student_performance AS (
  SELECT
    s.student_id,
    s.full_name,
    AVG(CASE
      WHEN e.grade = 'A' THEN 4.0
      WHEN e.grade = 'B' THEN 3.0
      WHEN e.grade = 'C' THEN 2.0
      WHEN e.grade = 'D' THEN 1.0
      WHEN e.grade = 'F' THEN 0.0
    END) AS gpa
  FROM training.student s
  JOIN training.enrollment e ON s.student_id = e.student_id
  WHERE e.grade IS NOT NULL
  GROUP BY s.student_id, s.full_name
)
SELECT full_name, ROUND(gpa::NUMERIC, 2) AS gpa
FROM student_performance
WHERE gpa >= 3.0
ORDER BY gpa DESC;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Extend the CTE to also show how many courses each
--      top-performing student completed.
--   2. Add a second CTE that counts credits per student,
--      then join both CTEs in the final SELECT.
-- -------------------------------------------------------
