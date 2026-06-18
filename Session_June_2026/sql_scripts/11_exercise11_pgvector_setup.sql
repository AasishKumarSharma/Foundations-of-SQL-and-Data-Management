-- =============================================================================
-- Exercise 11: Creating a Vector Table (pgvector)
-- Topic: vector data type, INSERT with embeddings
--
-- PREREQUISITE: pgvector extension must be enabled.
--   Run as superuser:  CREATE EXTENSION IF NOT EXISTS vector;
--
-- NOTE ON DIMENSIONS
--   Production systems typically use 384-dim (Sentence-BERT) or
--   1536-dim (OpenAI) embeddings.  For this demo we use 8-dimensional
--   vectors so they fit on screen and are easy to reason about.
--   The SQL syntax is identical regardless of dimension.
-- =============================================================================

-- Confirm the extension is active
SELECT extname, extversion FROM pg_extension WHERE extname = 'vector';

-- -------------------------
-- Create the document table
-- -------------------------
CREATE TABLE training.document (
  doc_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title          VARCHAR(200) NOT NULL,
  content        TEXT         NOT NULL,
  topic          VARCHAR(50),
  embedding      vector(8)    -- 8-dimensional demo (use 384 in production)
);

-- -------------------------
-- Insert sample documents
-- Vectors are hand-crafted so that:
--   • SQL / database topics cluster together (dimensions 1-4 dominate)
--   • ML / AI topics cluster together (dimensions 5-8 dominate)
--   • Mixed topics sit in between
-- -------------------------
INSERT INTO training.document (title, content, topic, embedding) VALUES
  ('SQL Fundamentals',
   'SQL is a declarative language for querying relational databases.',
   'database',
   '[0.9, 0.8, 0.7, 0.6, 0.1, 0.1, 0.1, 0.1]'),

  ('Database Indexing',
   'Indexes improve query performance by reducing the rows scanned.',
   'database',
   '[0.8, 0.9, 0.6, 0.7, 0.1, 0.2, 0.1, 0.1]'),

  ('ACID Transactions',
   'ACID guarantees atomicity, consistency, isolation, and durability.',
   'database',
   '[0.7, 0.7, 0.9, 0.8, 0.1, 0.1, 0.2, 0.1]'),

  ('Query Optimization',
   'The query planner chooses the lowest-cost execution plan.',
   'database',
   '[0.6, 0.8, 0.8, 0.9, 0.2, 0.1, 0.1, 0.1]'),

  ('Neural Networks',
   'Neural networks learn representations through layered transformations.',
   'machine_learning',
   '[0.1, 0.1, 0.1, 0.2, 0.9, 0.8, 0.7, 0.6]'),

  ('Embeddings and Vectors',
   'Word embeddings map tokens to dense vector spaces capturing semantics.',
   'machine_learning',
   '[0.1, 0.2, 0.1, 0.1, 0.8, 0.9, 0.8, 0.7]'),

  ('Large Language Models',
   'LLMs are transformer-based models trained on massive text corpora.',
   'machine_learning',
   '[0.1, 0.1, 0.2, 0.1, 0.7, 0.8, 0.9, 0.8]'),

  ('RAG: Retrieval-Augmented Generation',
   'RAG combines vector search with LLMs to ground answers in your data.',
   'machine_learning',
   '[0.2, 0.1, 0.1, 0.1, 0.6, 0.7, 0.8, 0.9]'),

  ('pgvector Extension',
   'pgvector adds vector similarity search to PostgreSQL.',
   'mixed',
   '[0.5, 0.5, 0.4, 0.4, 0.5, 0.5, 0.4, 0.4]'),

  ('Data Pipelines for ML',
   'Efficient data pipelines feed clean, versioned data to ML training.',
   'mixed',
   '[0.4, 0.4, 0.3, 0.5, 0.4, 0.5, 0.5, 0.5]');

-- Verify
SELECT doc_id, title, topic FROM training.document ORDER BY doc_id;
