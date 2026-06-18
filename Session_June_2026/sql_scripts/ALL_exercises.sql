-- =============================================================================
-- GWDG SQL Fundamentals Course — All Exercises in Sequence
-- Run this file to set up the complete demo database in one shot.
--
--   psql -d sql_course -f ALL_exercises.sql
--
-- Prerequisites: PostgreSQL 16+, pgvector extension enabled.
--   sudo -u postgres psql -f 00_setup.sql
-- =============================================================================

\echo '--- Exercise 1: Schema & Tables ---'
\i 01_exercise1_schema.sql

\echo '--- Exercise 2: Insert Data ---'
\i 02_exercise2_data.sql

\echo '--- Exercise 3: Basic SELECT ---'
\i 03_exercise3_select.sql

\echo '--- Exercise 4: Joins ---'
\i 04_exercise4_joins.sql

\echo '--- Exercise 5: Aggregation ---'
\i 05_exercise5_aggregation.sql

\echo '--- Exercise 6: Sub-Queries ---'
\i 06_exercise6_subqueries.sql

\echo '--- Exercise 7: CTEs ---'
\i 07_exercise7_ctes.sql

\echo '--- Exercise 8: Window Functions ---'
\i 08_exercise8_window.sql

\echo '--- Exercise 9: Views ---'
\i 09_exercise9_views.sql

\echo '--- Exercise 10: Indexes & EXPLAIN ---'
\i 10_exercise10_indexes.sql

\echo '--- Exercise 11: pgvector Table & Data ---'
\i 11_exercise11_pgvector_setup.sql

\echo '--- Exercise 12: Vector Similarity Search ---'
\i 12_exercise12_similarity_search.sql

\echo '--- Exercise 13: Vector Indexes ---'
\i 13_exercise13_vector_indexes.sql

\echo '--- Bonus: Combined SQL + Vector Query ---'
\i 14_bonus_combined_sql_vector.sql

\echo '=== All exercises complete ==='
