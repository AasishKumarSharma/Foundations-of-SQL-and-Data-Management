-- =============================================================================
-- Bonus: Combining SQL with Vectors — Real Power
-- Topic: vector search + relational filters in one query
--
-- This extends the document table with author and year columns
-- to demonstrate the hybrid search from the slides.
-- =============================================================================

-- Add relational columns to the document table
ALTER TABLE training.document
  ADD COLUMN IF NOT EXISTS published_year INTEGER,
  ADD COLUMN IF NOT EXISTS author_name     VARCHAR(100);

-- Set some author/year data on existing rows
UPDATE training.document SET published_year = 1970, author_name = 'Codd, E.F.'
  WHERE title IN ('SQL Fundamentals', 'ACID Transactions', 'Database Indexing');

UPDATE training.document SET published_year = 2020, author_name = 'Vaswani, A.'
  WHERE title IN ('Neural Networks', 'Large Language Models', 'Embeddings and Vectors');

UPDATE training.document SET published_year = 2023, author_name = 'Lewis, P.'
  WHERE title IN ('RAG: Retrieval-Augmented Generation', 'pgvector Extension');

UPDATE training.document SET published_year = 2019, author_name = 'Hellerstein, J.'
  WHERE title IN ('Query Optimization', 'Data Pipelines for ML');

-- -------------------------
-- Hybrid query: vector similarity + relational filter
-- -------------------------
SELECT
  doc_id,
  title,
  author_name,
  published_year,
  ROUND((1 - (embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'))::NUMERIC, 4)
    AS similarity
FROM training.document
WHERE author_name = 'Codd, E.F.'
  AND published_year >= 1970
ORDER BY embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'
LIMIT 10;

-- -------------------------------------------------------
-- This single query combines:
--   1. Semantic search  (vector similarity via <=>)
--   2. Relational filter (author_name, published_year)
--   3. Standard SQL     (SELECT, WHERE, ORDER BY, LIMIT)
-- — the unified SQL + vector model in one statement.
-- -------------------------------------------------------
