-- ============================================================================
-- EXPERIAN KIOSK - PostgreSQL Database Setup Script
-- ============================================================================
-- 
-- This script creates the questions table with the explanation column
-- and populates it with sample data
--
-- Usage:
--   psql -U postgres -d experian_kiosk -f setup_database.sql
--
-- Or copy/paste individual sections into pgAdmin
-- ============================================================================


-- ============================================================================
-- STEP 1: CREATE DATABASE (Run as postgres user)
-- ============================================================================
-- Uncomment if database doesn't exist
-- CREATE DATABASE experian_kiosk;


-- ============================================================================
-- STEP 2: CREATE QUESTIONS TABLE
-- ============================================================================
-- This table stores all quiz questions with explanation support

DROP TABLE IF EXISTS questions CASCADE;

CREATE TABLE questions (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    question TEXT NOT NULL,
    options JSON NOT NULL,
    correct_answer VARCHAR(255) NOT NULL,
    difficulty_level VARCHAR(50) NOT NULL,
    explanation TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add comment to table
COMMENT ON TABLE questions IS 'Quiz questions for Experian Kiosk with explanation support';
COMMENT ON COLUMN questions.explanation IS 'Detailed explanation for why the correct answer is right';


-- ============================================================================
-- STEP 3: CREATE INDEXES FOR BETTER QUERY PERFORMANCE
-- ============================================================================

CREATE INDEX idx_product_name ON questions(product_name);
CREATE INDEX idx_difficulty_level ON questions(difficulty_level);
CREATE INDEX idx_product_difficulty ON questions(product_name, difficulty_level);


-- ============================================================================
-- STEP 4: INSERT SAMPLE DATA - PRODUCT LINES
-- ============================================================================

-- Product: FraudDefender
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'Which is Experian''s cloud-based, AI-powered solution designed to combat online fraud without compromising customer experience?',
    '["A. FraudShield", "B. SecureID", "C. TrustGuard", "D. FraudDefender"]',
    'D',
    'Easy',
    'FraudDefender is Experian''s cloud-based, AI-powered solution designed to combat online fraud without compromising customer experience, using adaptive machine learning and device fingerprinting to achieve 99.9% transaction classification accuracy.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'What percentage of transaction classification accuracy does FraudDefender achieve?',
    '["A. 95%", "B. 97%", "C. 99.9%", "D. 100%"]',
    'C',
    'Easy',
    'FraudDefender achieves 99.9% transaction classification accuracy through its advanced adaptive machine learning algorithms and device fingerprinting technology.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'Which technology does FraudDefender use for enhanced fraud detection?',
    '["A. Static rules only", "B. Adaptive machine learning and device fingerprinting", "C. Manual review only", "D. Basic pattern matching"]',
    'B',
    'Medium',
    'FraudDefender uses adaptive machine learning combined with device fingerprinting technology to dynamically detect and prevent fraudulent transactions in real-time.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'What is a key advantage of FraudDefender in the customer experience?',
    '["A. It slows down transactions", "B. It requires additional verification for all customers", "C. It combats fraud without compromising customer experience", "D. It blocks all transactions from new customers"]',
    'C',
    'Medium',
    'A key advantage of FraudDefender is that it effectively combats fraud while maintaining a seamless customer experience, minimizing friction in legitimate transactions.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'How does FraudDefender''s machine learning improve over time?',
    '["A. It becomes less effective", "B. It learns from new fraud patterns and adapts to evolving threats", "C. It requires manual updates", "D. It cannot be updated"]',
    'B',
    'Hard',
    'FraudDefender''s adaptive machine learning continuously learns from new fraud patterns and evolving threats, becoming more effective at detecting sophisticated fraud schemes as it processes more transactions.'
);


-- ============================================================================
-- STEP 5: INSERT SAMPLE DATA - CREDIT INTELLIGENCE
-- ============================================================================

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'What is Experian''s Credit Intelligence platform used for?',
    '["A. Selling credit cards", "B. Credit risk assessment and business decisioning", "C. Marketing campaigns only", "D. Storing financial data"]',
    'B',
    'Easy',
    'Experian''s Credit Intelligence platform is a comprehensive solution for credit risk assessment and business decisioning, helping lenders and businesses make informed decisions.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'Which data point is most important in Credit Intelligence analytics?',
    '["A. Customer age alone", "B. Payment history and credit utilization", "C. Current employment only", "D. Social media activity"]',
    'B',
    'Medium',
    'Payment history and credit utilization are among the most important data points in Credit Intelligence analytics for assessing creditworthiness and predicting default risk.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'How does Credit Intelligence help financial institutions?',
    '["A. It eliminates the need for credit analysis", "B. It provides data-driven insights for better lending decisions", "C. It guarantees no defaults", "D. It removes credit checks"]',
    'B',
    'Medium',
    'Credit Intelligence helps financial institutions by providing comprehensive data-driven insights and analytics that enable better lending decisions, improved risk management, and portfolio optimization.'
);


-- ============================================================================
-- STEP 6: INSERT SAMPLE DATA - IDENTITY VERIFICATION
-- ============================================================================

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Identity Verification',
    'What is the primary purpose of Identity Verification solutions?',
    '["A. To store passwords", "B. To verify and authenticate customer identities", "C. To track social media", "D. To collect marketing data"]',
    'B',
    'Easy',
    'The primary purpose of Identity Verification solutions is to verify and authenticate customer identities, preventing fraud and ensuring compliance with regulatory requirements.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Identity Verification',
    'Which method is most effective for identity verification?',
    '["A. Email address only", "B. Multi-factor verification including document and biometric checks", "C. Username only", "D. IP address alone"]',
    'B',
    'Medium',
    'Multi-factor identity verification that combines document verification, biometric checks, and other authentication methods is most effective at preventing identity fraud and ensuring genuine customer verification.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Identity Verification',
    'How does real-time identity verification improve security?',
    '["A. It delays all transactions", "B. It catches fraudulent activity immediately", "C. It requires customers to visit a branch", "D. It has no impact on security"]',
    'B',
    'Hard',
    'Real-time identity verification immediately catches fraudulent activity by verifying identities instantly during transaction or account opening processes, preventing fraud before it occurs.'
);


-- ============================================================================
-- STEP 7: INSERT SAMPLE DATA - DATA SERVICES
-- ============================================================================

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Data Services',
    'What does Experian Data Services provide?',
    '["A. Credit cards", "B. Comprehensive consumer and business data for analytics", "C. Insurance only", "D. Loan origination"]',
    'B',
    'Easy',
    'Experian Data Services provides comprehensive consumer and business data that organizations use for analytics, customer insights, risk management, and business intelligence.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Data Services',
    'How can businesses use Experian Data Services?',
    '["A. Marketing insights and customer segmentation", "B. Risk assessment and pricing", "C. Fraud prevention", "D. All of the above"]',
    'D',
    'Medium',
    'Businesses can use Experian Data Services for multiple purposes including marketing insights, customer segmentation, risk assessment, pricing optimization, and fraud prevention.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Data Services',
    'What is the advantage of using real-time data from Experian?',
    '["A. Data is more expensive", "B. Decisions can be made instantly with current information", "C. Data is less accurate", "D. Updates happen monthly only"]',
    'B',
    'Hard',
    'Real-time data from Experian enables organizations to make immediate decisions based on the most current information, improving response times and decision accuracy in dynamic business environments.'
);


-- ============================================================================
-- STEP 8: INSERT SAMPLE DATA - COMPANY & OPERATIONS
-- ============================================================================

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'In what year was Experian founded?',
    '["A. 1980", "B. 1995", "C. 1996", "D. 2000"]',
    'C',
    'Easy',
    'Experian was founded in 1996 as a global information services company specializing in data and analytics.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'What is Experian''s primary focus?',
    '["A. Real estate", "B. Information services, data and analytics", "C. Manufacturing", "D. Retail"]',
    'B',
    'Easy',
    'Experian''s primary focus is providing information services, data, and analytics solutions to help businesses and consumers make informed decisions.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'What does the "Power of You" initiative refer to?',
    '["A. Employee wellness program", "B. Empowering consumers with their own data and credit insights", "C. Marketing campaign", "D. New product line"]',
    'B',
    'Medium',
    'The "Power of You" initiative refers to Experian''s effort to empower consumers by giving them access to and control over their own data and credit insights, promoting financial literacy and transparency.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'How many employees does Experian approximately have?',
    '["A. 5,000", "B. 10,000", "C. 22,000", "D. 50,000"]',
    'C',
    'Medium',
    'Experian has approximately 22,000 employees worldwide, operating across multiple continents to serve global clients and customers.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'In which industries does Experian operate?',
    '["A. Financial services only", "B. Financial services, retail, and telecommunications", "C. Healthcare only", "D. Government only"]',
    'B',
    'Hard',
    'Experian operates across multiple industries including financial services, retail, telecommunications, and other sectors, providing data and analytics solutions tailored to each industry''s needs.'
);


-- ============================================================================
-- STEP 9: VERIFY DATA INSERTION
-- ============================================================================
-- Check total questions inserted
SELECT 
    COUNT(*) as total_questions,
    COUNT(DISTINCT product_name) as unique_products
FROM questions;

-- Check questions by product
SELECT 
    product_name,
    difficulty_level,
    COUNT(*) as count
FROM questions
GROUP BY product_name, difficulty_level
ORDER BY product_name, difficulty_level;

-- Check if explanations are present
SELECT 
    COUNT(*) as questions_with_explanations
FROM questions
WHERE explanation != '';

-- Sample query to retrieve questions
SELECT 
    id,
    product_name,
    question,
    options,
    correct_answer,
    difficulty_level,
    explanation
FROM questions
WHERE product_name = 'FraudDefender'
LIMIT 1;


-- ============================================================================
-- STEP 10: HELPFUL QUERIES FOR YOUR APPLICATION
-- ============================================================================

-- Get all questions for a specific product
-- SELECT * FROM questions WHERE product_name = 'FraudDefender' ORDER BY difficulty_level;

-- Get questions by difficulty
-- SELECT * FROM questions WHERE difficulty_level = 'Easy' ORDER BY product_name;

-- Get random questions for quiz (5 questions)
-- SELECT * FROM questions WHERE product_name = 'FraudDefender' ORDER BY RANDOM() LIMIT 5;

-- Get questions filtered by product and difficulty
-- SELECT * FROM questions 
-- WHERE product_name = 'FraudDefender' AND difficulty_level = 'Medium'
-- ORDER BY id;

-- Count questions by product and difficulty
-- SELECT product_name, difficulty_level, COUNT(*) FROM questions 
-- GROUP BY product_name, difficulty_level 
-- ORDER BY product_name;

-- Get all unique products
-- SELECT DISTINCT product_name FROM questions ORDER BY product_name;

-- Search for questions containing specific keyword
-- SELECT * FROM questions 
-- WHERE question ILIKE '%fraud%' 
-- ORDER BY product_name;


-- ============================================================================
-- STEP 11: TABLE STATISTICS
-- ============================================================================

-- This should show your data after insertion:
-- Questions inserted: 15 samples
-- Products: 5 (FraudDefender, Credit Intelligence, Identity Verification, Data Services, Company)
-- Difficulty levels: Easy, Medium, Hard
-- All questions have explanations

