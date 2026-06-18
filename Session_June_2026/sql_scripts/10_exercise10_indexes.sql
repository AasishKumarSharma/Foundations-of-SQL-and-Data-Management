-- =============================================================================
-- Exercise 10: Creating Indexes & Reading Query Plans
-- Topic: CREATE INDEX, partial index, EXPLAIN ANALYZE
-- =============================================================================

-- Index on a frequently filtered column
CREATE INDEX idx_student_year
  ON training.student(enrollment_year);

-- Composite index for join lookups
CREATE INDEX idx_enrollment_lookup
  ON training.enrollment(student_id, course_id);

-- Partial index — only index rows where a grade exists
CREATE INDEX idx_graded_enrollments
  ON training.enrollment(student_id)
  WHERE grade IS NOT NULL;

-- Unique index (alternative to UNIQUE constraint)
CREATE UNIQUE INDEX idx_student_email
  ON training.student(email);

-- -------------------------------------------------------
-- EXPLAIN ANALYZE: see how the planner executes a query
-- -------------------------------------------------------

EXPLAIN ANALYZE
SELECT s.full_name, c.title
FROM training.student s
JOIN training.enrollment e ON s.student_id = e.student_id
JOIN training.course     c ON e.course_id  = c.course_id
WHERE s.enrollment_year = 2023;

-- -------------------------------------------------------
-- What to look for in the output:
--   • "Seq Scan"   → full table scan (no index used)
--   • "Index Scan" → index was used (faster on large tables)
--   • Rows=N (estimated) vs actual rows — gap means stale stats
--   • Total execution time at the bottom
-- -------------------------------------------------------

-- List all indexes on the training schema
SELECT
  indexname,
  tablename,
  indexdef
FROM pg_indexes
WHERE schemaname = 'training'
ORDER BY tablename, indexname;
