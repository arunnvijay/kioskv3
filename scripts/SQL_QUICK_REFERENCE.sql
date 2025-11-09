-- ============================================================================
-- EXPERIAN KIOSK - SQL QUICK REFERENCE
-- ============================================================================
-- Copy and paste these queries into your SQL client
-- ============================================================================


-- ============================================================================
-- 📊 DATA VERIFICATION QUERIES
-- ============================================================================

-- Check total questions in database
SELECT COUNT(*) as total_questions FROM questions;

-- Check questions by product
SELECT product_name, COUNT(*) as count 
FROM questions 
GROUP BY product_name 
ORDER BY product_name;

-- Check questions by difficulty
SELECT difficulty_level, COUNT(*) as count 
FROM questions 
GROUP BY difficulty_level 
ORDER BY difficulty_level;

-- Check questions by product and difficulty
SELECT 
    product_name,
    difficulty_level,
    COUNT(*) as count
FROM questions
GROUP BY product_name, difficulty_level
ORDER BY product_name, difficulty_level;

-- Check if all questions have explanations
SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN explanation != '' THEN 1 END) as with_explanation,
    COUNT(CASE WHEN explanation = '' THEN 1 END) as without_explanation
FROM questions;

-- Get list of all products
SELECT DISTINCT product_name 
FROM questions 
ORDER BY product_name;


-- ============================================================================
-- 🎯 QUIZ QUERIES
-- ============================================================================

-- Get all easy questions for FraudDefender
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender' 
  AND difficulty_level = 'Easy'
ORDER BY id;

-- Get all medium questions for FraudDefender
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender' 
  AND difficulty_level = 'Medium'
ORDER BY id;

-- Get all hard questions for FraudDefender
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender' 
  AND difficulty_level = 'Hard'
ORDER BY id;

-- Get 5 random questions for quiz
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender'
ORDER BY RANDOM() 
LIMIT 5;

-- Get specific question by ID
SELECT * 
FROM questions 
WHERE id = 1;

-- Get questions for any product
SELECT * 
FROM questions 
WHERE product_name = 'Credit Intelligence'
ORDER BY difficulty_level;


-- ============================================================================
-- 🔍 SEARCH QUERIES
-- ============================================================================

-- Search questions by keyword
SELECT id, product_name, question, difficulty_level
FROM questions 
WHERE question ILIKE '%fraud%'
ORDER BY product_name, difficulty_level;

-- Search questions containing "machine learning"
SELECT * 
FROM questions 
WHERE question ILIKE '%machine learning%'
  OR explanation ILIKE '%machine learning%';

-- Search questions by product name pattern
SELECT * 
FROM questions 
WHERE product_name ILIKE '%fraud%'
ORDER BY product_name;


-- ============================================================================
-- 📝 INSERT QUERIES - USE THESE TO ADD MORE QUESTIONS
-- ============================================================================

-- Template for inserting new question
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'ProductName',
    'Your question here?',
    '["A. Option 1", "B. Option 2", "C. Option 3", "D. Option 4"]',
    'A',
    'Easy',
    'Explanation of why A is correct'
);

-- Example: Add new FraudDefender question
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'What is the main benefit of real-time fraud detection?',
    '["A. Reduces costs", "B. Prevents fraud before it occurs", "C. Increases customer fees", "D. Slows down transactions"]',
    'B',
    'Medium',
    'Real-time fraud detection prevents fraud before it occurs, protecting both customers and financial institutions.'
);

-- Example: Add new Credit Intelligence question
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'What metric is most important for risk assessment?',
    '["A. Customer age", "B. Employment history", "C. Credit score and payment history", "D. Location only"]',
    'C',
    'Hard',
    'Credit score and payment history are key metrics for assessing creditworthiness and predicting future payment behavior.'
);


-- ============================================================================
-- ✏️ UPDATE QUERIES
-- ============================================================================

-- Update explanation for a question
UPDATE questions 
SET explanation = 'New explanation text here'
WHERE id = 1;

-- Update difficulty level
UPDATE questions 
SET difficulty_level = 'Hard'
WHERE id = 1;

-- Update correct answer
UPDATE questions 
SET correct_answer = 'B'
WHERE id = 1;

-- Add missing explanation
UPDATE questions 
SET explanation = 'Explanation text'
WHERE id = 1 AND explanation = '';

-- Bulk update: Add explanations where missing
UPDATE questions 
SET explanation = 'Default explanation'
WHERE explanation = ''
  AND product_name = 'FraudDefender';


-- ============================================================================
-- 🗑️ DELETE QUERIES
-- ============================================================================

-- Delete a specific question
DELETE FROM questions 
WHERE id = 1;

-- Delete all questions for a product
DELETE FROM questions 
WHERE product_name = 'FraudDefender';

-- Delete all hard questions
DELETE FROM questions 
WHERE difficulty_level = 'Hard';

-- Delete all questions (use with caution!)
DELETE FROM questions;


-- ============================================================================
-- 📊 ANALYSIS QUERIES
-- ============================================================================

-- Count questions by product and difficulty
SELECT 
    product_name,
    difficulty_level,
    COUNT(*) as total,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY product_name), 2) as percentage
FROM questions
GROUP BY product_name, difficulty_level
ORDER BY product_name, difficulty_level;

-- Questions added in last 7 days
SELECT 
    product_name,
    COUNT(*) as new_questions
FROM questions 
WHERE created_at >= CURRENT_DATE - INTERVAL '7 days'
GROUP BY product_name;

-- Most recent questions
SELECT 
    id,
    product_name,
    question,
    created_at
FROM questions 
ORDER BY created_at DESC 
LIMIT 10;

-- Questions by creation date
SELECT 
    DATE(created_at) as date,
    COUNT(*) as questions_added
FROM questions 
GROUP BY DATE(created_at)
ORDER BY date DESC;


-- ============================================================================
-- 🔄 MAINTENANCE QUERIES
-- ============================================================================

-- Check database size
SELECT 
    pg_size_pretty(pg_total_relation_size('questions')) as table_size;

-- Analyze table performance
ANALYZE questions;

-- Rebuild indexes for performance
REINDEX TABLE questions;

-- Vacuum table (cleanup)
VACUUM questions;

-- Get table structure
\d questions

-- Get index information
SELECT * FROM pg_indexes 
WHERE tablename = 'questions';


-- ============================================================================
-- 📋 EXPORT/BACKUP QUERIES
-- ============================================================================

-- Export all data as CSV
COPY questions TO '/tmp/questions_backup.csv' WITH CSV HEADER;

-- Export specific columns as CSV
COPY (SELECT id, product_name, question, correct_answer FROM questions) 
TO '/tmp/questions_simple.csv' WITH CSV HEADER;

-- Export with specific product
COPY (SELECT * FROM questions WHERE product_name = 'FraudDefender')
TO '/tmp/frauddefender_questions.csv' WITH CSV HEADER;


-- ============================================================================
-- 🎬 SAMPLE WORKFLOWS
-- ============================================================================

-- WORKFLOW 1: Get 5 random questions for a quiz
-- Step 1: Select product
-- Step 2: Get random questions
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender'
ORDER BY RANDOM() 
LIMIT 5;


-- WORKFLOW 2: Check user answer
-- Step 1: Get question
SELECT * FROM questions WHERE id = 1;
-- Step 2: Compare user answer with correct_answer (in application code)


-- WORKFLOW 3: Show explanation for wrong answer
-- Step 1: User answered wrong
-- Step 2: Get explanation
SELECT explanation 
FROM questions 
WHERE id = 1;
-- Step 3: Display to user


-- WORKFLOW 4: Get difficulty distribution for a product
SELECT 
    product_name,
    difficulty_level,
    COUNT(*) as count
FROM questions
WHERE product_name = 'FraudDefender'
GROUP BY difficulty_level
ORDER BY 
    CASE 
        WHEN difficulty_level = 'Easy' THEN 1
        WHEN difficulty_level = 'Medium' THEN 2
        WHEN difficulty_level = 'Hard' THEN 3
    END;


-- ============================================================================
-- 💡 USEFUL JOINS (for future tables)
-- ============================================================================

-- When you add user_attempts table:
-- SELECT 
--     u.id,
--     u.user_answer,
--     q.correct_answer,
--     CASE WHEN u.user_answer = q.correct_answer THEN 'Correct' ELSE 'Wrong' END as result,
--     q.explanation
-- FROM user_attempts u
-- JOIN questions q ON u.question_id = q.id
-- WHERE u.user_id = 1;


-- ============================================================================
-- 🔐 PERMISSIONS & SECURITY
-- ============================================================================

-- Create read-only user for application
-- CREATE USER app_user WITH PASSWORD 'secure_password';
-- GRANT CONNECT ON DATABASE experian_kiosk TO app_user;
-- GRANT USAGE ON SCHEMA public TO app_user;
-- GRANT SELECT ON questions TO app_user;

-- Create admin user
-- CREATE USER admin_user WITH PASSWORD 'secure_password' CREATEDB;
-- GRANT ALL PRIVILEGES ON DATABASE experian_kiosk TO admin_user;


-- ============================================================================
-- 📌 NOTES FOR DEVELOPERS
-- ============================================================================

-- Options format: Valid JSON array of strings
-- Example: '["A. Option 1", "B. Option 2", "C. Option 3", "D. Option 4"]'

-- Correct answer: Single letter A, B, C, or D
-- Example: 'A'

-- Difficulty level: One of 'Easy', 'Medium', 'Hard'
-- Use exact spelling for consistency

-- Explanation: Detailed text explaining the correct answer
-- Should be 1-3 sentences

-- Always use double single quotes for apostrophes in SQL strings
-- Wrong: 'Experian's solution'
-- Right: 'Experian''s solution'

-- Timestamps are automatically set on insert/update
-- created_at: Set when question is created
-- updated_at: Set when question is updated

