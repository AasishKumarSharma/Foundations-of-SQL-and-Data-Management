-- =============================================================================
-- Exercise 8: Window Functions (Advanced)
-- Topic: RANK(), PARTITION BY, OVER clause
-- =============================================================================

-- Query 10: Rank students within their program by GPA
WITH student_gpa AS (
  SELECT
    s.student_id,
    s.full_name,
    s.program,
    AVG(CASE
      WHEN e.grade = 'A' THEN 4.0
      WHEN e.grade = 'B' THEN 3.0
      WHEN e.grade = 'C' THEN 2.0
      ELSE 1.0
    END) AS gpa
  FROM training.student s
  JOIN training.enrollment e ON s.student_id = e.student_id
  WHERE e.grade IS NOT NULL
  GROUP BY s.student_id, s.full_name, s.program
)
SELECT
  full_name,
  program,
  ROUND(gpa::NUMERIC, 2) AS gpa,
  RANK() OVER (PARTITION BY program ORDER BY gpa DESC) AS program_rank
FROM student_gpa
ORDER BY program, program_rank;

-- Bonus: running enrollment count per student (ROW_NUMBER example)
SELECT
  s.full_name,
  c.title,
  e.enrolled_at,
  ROW_NUMBER() OVER (
    PARTITION BY s.student_id
    ORDER BY e.enrolled_at
  ) AS enrollment_sequence
FROM training.enrollment e
JOIN training.student s ON e.student_id = s.student_id
JOIN training.course  c ON e.course_id  = c.course_id
ORDER BY s.full_name, enrollment_sequence;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Use DENSE_RANK() instead of RANK(). What is different
--      when two students share the same GPA?
--   2. Add a LAG() window function to show each student's
--      previous grade (ordered by enrolled_at).
-- -------------------------------------------------------
