-- =============================================================================
-- Exercise 13: Vector Indexes for Performance
-- Topic: IVFFlat, HNSW index types, when to use each
--
-- NOTE: IVFFlat requires at least as many rows as the 'lists' parameter.
--       With our 10-row demo table, use lists=1.
--       In production (10k+ rows) use lists=100 as shown in the slides.
-- =============================================================================

-- -------------------------
-- IVFFlat index
-- Good for: large datasets, moderate recall requirements
-- -------------------------
CREATE INDEX idx_document_embedding_ivf
  ON training.document
  USING ivfflat (embedding vector_cosine_ops)
  WITH (lists = 1);   -- use lists=100 in production with 10k+ rows

-- -------------------------
-- HNSW index
-- Good for: high recall, lower query latency at the cost of more memory
-- -------------------------
CREATE INDEX idx_document_embedding_hnsw
  ON training.document
  USING hnsw (embedding vector_cosine_ops)
  WITH (m = 4, ef_construction = 16);  -- lower values for demo; production: m=16, ef=64

-- -------------------------------------------------------
-- Confirm indexes were created
-- -------------------------------------------------------
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'document' AND schemaname = 'training';

-- -------------------------------------------------------
-- Run the same similarity search — now uses the index
-- -------------------------------------------------------
SET enable_seqscan = off;   -- force index usage for demo

SELECT
  doc_id,
  title,
  topic,
  ROUND((1 - (embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'))::NUMERIC, 4)
    AS cosine_similarity
FROM training.document
ORDER BY embedding <=> '[0.85, 0.85, 0.75, 0.75, 0.1, 0.1, 0.1, 0.1]'
LIMIT 5;

SET enable_seqscan = on;    -- restore default

-- -------------------------------------------------------
-- Index trade-offs summary:
--   IVFFlat  — faster to build, less RAM, lower recall
--   HNSW     — slower to build, more RAM, higher recall
--              better for real-time / low-latency needs
-- -------------------------------------------------------
