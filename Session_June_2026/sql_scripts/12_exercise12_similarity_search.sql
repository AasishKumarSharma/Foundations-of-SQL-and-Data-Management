-- =============================================================================
-- Exercise 12: Vector Similarity Search
-- Topic: <=> cosine distance, <-> L2 distance, <#> inner product
-- =============================================================================

-- -------------------------------------------------------
-- Demo 1: Find documents similar to a "database" query vector
-- The query vector leans toward SQL/database space (dims 1-4 high)
-- -------------------------------------------------------
SELECT
  doc_id,
  title,
  topic,
  ROUND((1 - (embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'))::NUMERIC, 4)
    AS cosine_similarity
FROM training.document
ORDER BY embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'
LIMIT 5;

-- Expected: SQL Fundamentals, Database Indexing, ACID, Query Optimization
-- appear at the top.

-- -------------------------------------------------------
-- Demo 2: Find documents similar to an "ML" query vector
-- The query vector leans toward ML/AI space (dims 5-8 high)
-- -------------------------------------------------------
SELECT
  doc_id,
  title,
  topic,
  ROUND((1 - (embedding <=> '[0.1, 0.1, 0.1, 0.1, 0.85, 0.85, 0.75, 0.75]'))::NUMERIC, 4)
    AS cosine_similarity
FROM training.document
ORDER BY embedding <=> '[0.1, 0.1, 0.1, 0.1, 0.85, 0.85, 0.75, 0.75]'
LIMIT 5;

-- Expected: Neural Networks, Embeddings, LLMs, RAG appear at the top.

-- -------------------------------------------------------
-- Distance operators reference
-- -------------------------------------------------------
-- <=>   Cosine distance      (0 = identical, 1 = orthogonal, 2 = opposite)
-- <->   L2 / Euclidean distance
-- <#>   Negative inner product (use ORDER BY ... ASC for max similarity)

-- Same search using L2 distance instead of cosine
SELECT
  doc_id,
  title,
  topic,
  ROUND((embedding <-> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]')::NUMERIC, 4)
    AS l2_distance
FROM training.document
ORDER BY embedding <-> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'
LIMIT 5;

-- -------------------------------------------------------
-- Try it yourself:
--   1. Change the query vector so dimensions 1-4 AND 5-8 are
--      equally high (e.g. [0.6,0.6,0.6,0.6,0.6,0.6,0.6,0.6]).
--      Which documents appear at the top now?
--   2. Filter by topic = 'database' AND find the most similar
--      document within that subset only.
-- -------------------------------------------------------
