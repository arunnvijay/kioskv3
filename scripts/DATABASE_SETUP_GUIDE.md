# 🗄️ PostgreSQL Database Setup Guide

## 📋 Overview

This guide explains how to create the Experian Kiosk database and populate it with sample questions.

---

## 📂 Files Provided

| File | Purpose |
|------|---------|
| `setup_database.sql` | Complete SQL script with table creation and sample data |
| This file | Instructions and SQL examples |

---

## 🚀 Quick Setup (5 Minutes)

### Option 1: Using Command Line (Fastest)

```bash
# Connect to PostgreSQL as admin
psql -U postgres

# Create database
CREATE DATABASE experian_kiosk;

# Exit psql
\q

# Run the setup script
psql -U postgres -d experian_kiosk -f setup_database.sql
```

### Option 2: Using pgAdmin (GUI - Easiest)

```
1. Open pgAdmin
2. Right-click "Databases"
3. Create → Database
   Name: experian_kiosk
   Owner: postgres
4. Click Create
5. Open Query Tool
6. Copy/paste setup_database.sql contents
7. Click Execute
```

### Option 3: Using DBeaver (Professional)

```
1. Create connection to PostgreSQL
2. Right-click "Databases" → Create → Database
3. Name: experian_kiosk
4. Click Create
5. Open SQL Editor
6. Copy/paste setup_database.sql
7. Execute All
```

---

## 📊 Table Structure

### Questions Table

```sql
CREATE TABLE questions (
    id SERIAL PRIMARY KEY,                    -- Auto-increment ID
    product_name VARCHAR(255) NOT NULL,       -- Product name (e.g., "FraudDefender")
    question TEXT NOT NULL,                   -- The quiz question
    options JSON NOT NULL,                    -- Array of answer options
    correct_answer VARCHAR(255) NOT NULL,     -- Correct answer (A, B, C, or D)
    difficulty_level VARCHAR(50) NOT NULL,    -- Easy, Medium, Hard
    explanation TEXT NOT NULL DEFAULT '',     -- Explanation for correct answer ✨ NEW
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- When created
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP   -- When updated
);
```

### Sample Data Structure

```json
{
    "id": 1,
    "product_name": "FraudDefender",
    "question": "Which is Experian's cloud-based, AI-powered solution...",
    "options": ["A. FraudShield", "B. SecureID", "C. TrustGuard", "D. FraudDefender"],
    "correct_answer": "D",
    "difficulty_level": "Easy",
    "explanation": "FraudDefender is Experian's cloud-based, AI-powered solution..."
}
```

---

## 🛠️ Step-by-Step Instructions

### Step 1: Create Database

```sql
CREATE DATABASE experian_kiosk;
```

**Or if it already exists:**

```sql
DROP DATABASE IF EXISTS experian_kiosk;
CREATE DATABASE experian_kiosk;
```

### Step 2: Create Table

```sql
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
```

### Step 3: Create Indexes (For Performance)

```sql
CREATE INDEX idx_product_name ON questions(product_name);
CREATE INDEX idx_difficulty_level ON questions(difficulty_level);
CREATE INDEX idx_product_difficulty ON questions(product_name, difficulty_level);
```

### Step 4: Insert Sample Data

See sections below for INSERT queries.

### Step 5: Verify Data

```sql
-- Check total questions
SELECT COUNT(*) as total_questions FROM questions;

-- Check by product
SELECT product_name, COUNT(*) FROM questions GROUP BY product_name;

-- Check one question
SELECT * FROM questions LIMIT 1;
```

---

## 📝 INSERT Queries - By Product

### FraudDefender Questions

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'Which is Experian''s cloud-based, AI-powered solution designed to combat online fraud?',
    '["A. FraudShield", "B. SecureID", "C. TrustGuard", "D. FraudDefender"]',
    'D',
    'Easy',
    'FraudDefender is Experian''s cloud-based, AI-powered solution using adaptive machine learning and device fingerprinting to achieve 99.9% transaction classification accuracy.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'What percentage of transaction classification accuracy does FraudDefender achieve?',
    '["A. 95%", "B. 97%", "C. 99.9%", "D. 100%"]',
    'C',
    'Easy',
    'FraudDefender achieves 99.9% transaction classification accuracy through advanced adaptive machine learning and device fingerprinting technology.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'Which technology does FraudDefender use for enhanced fraud detection?',
    '["A. Static rules only", "B. Adaptive machine learning and device fingerprinting", "C. Manual review only", "D. Basic pattern matching"]',
    'B',
    'Medium',
    'FraudDefender uses adaptive machine learning combined with device fingerprinting for dynamic, real-time fraud detection.'
);
```

### Credit Intelligence Questions

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'What is Experian''s Credit Intelligence platform used for?',
    '["A. Selling credit cards", "B. Credit risk assessment and business decisioning", "C. Marketing campaigns only", "D. Storing financial data"]',
    'B',
    'Easy',
    'Experian''s Credit Intelligence platform is a comprehensive solution for credit risk assessment and business decisioning.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Credit Intelligence',
    'Which data point is most important in Credit Intelligence analytics?',
    '["A. Customer age alone", "B. Payment history and credit utilization", "C. Current employment only", "D. Social media activity"]',
    'B',
    'Medium',
    'Payment history and credit utilization are among the most important data points for assessing creditworthiness.'
);
```

### Identity Verification Questions

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Identity Verification',
    'What is the primary purpose of Identity Verification solutions?',
    '["A. To store passwords", "B. To verify and authenticate customer identities", "C. To track social media", "D. To collect marketing data"]',
    'B',
    'Easy',
    'Identity Verification solutions verify and authenticate customer identities, preventing fraud and ensuring regulatory compliance.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Identity Verification',
    'Which method is most effective for identity verification?',
    '["A. Email address only", "B. Multi-factor verification including document and biometric checks", "C. Username only", "D. IP address alone"]',
    'B',
    'Medium',
    'Multi-factor verification combining document verification, biometric checks, and other authentication methods is most effective.'
);
```

### Data Services Questions

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Data Services',
    'What does Experian Data Services provide?',
    '["A. Credit cards", "B. Comprehensive consumer and business data for analytics", "C. Insurance only", "D. Loan origination"]',
    'B',
    'Easy',
    'Experian Data Services provides comprehensive consumer and business data for analytics and business intelligence.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Data Services',
    'How can businesses use Experian Data Services?',
    '["A. Marketing insights", "B. Risk assessment", "C. Fraud prevention", "D. All of the above"]',
    'D',
    'Medium',
    'Businesses can use Data Services for marketing, risk assessment, pricing optimization, and fraud prevention.'
);
```

### Company/General Questions

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'In what year was Experian founded?',
    '["A. 1980", "B. 1995", "C. 1996", "D. 2000"]',
    'C',
    'Easy',
    'Experian was founded in 1996 as a global information services company.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'What is Experian''s primary focus?',
    '["A. Real estate", "B. Information services, data and analytics", "C. Manufacturing", "D. Retail"]',
    'B',
    'Easy',
    'Experian focuses on information services, data, and analytics solutions.'
);

INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'Company',
    'What does the "Power of You" initiative refer to?',
    '["A. Employee wellness", "B. Empowering consumers with their data and credit insights", "C. Marketing campaign", "D. New product line"]',
    'B',
    'Medium',
    'Power of You empowers consumers by giving them access to their own data and credit insights.'
);
```

---

## 🔍 Useful Query Examples

### Get All Questions for a Product

```sql
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender'
ORDER BY difficulty_level;
```

### Get Questions by Difficulty

```sql
SELECT * 
FROM questions 
WHERE difficulty_level = 'Easy'
ORDER BY product_name;
```

### Get Random Questions for Quiz (5 Questions)

```sql
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender'
ORDER BY RANDOM() 
LIMIT 5;
```

### Get Questions by Product and Difficulty

```sql
SELECT * 
FROM questions 
WHERE product_name = 'FraudDefender' 
  AND difficulty_level = 'Medium'
ORDER BY id;
```

### Count Questions by Product

```sql
SELECT product_name, COUNT(*) as count
FROM questions 
GROUP BY product_name 
ORDER BY product_name;
```

### Count Questions by Difficulty

```sql
SELECT difficulty_level, COUNT(*) as count
FROM questions 
GROUP BY difficulty_level 
ORDER BY 
    CASE 
        WHEN difficulty_level = 'Easy' THEN 1
        WHEN difficulty_level = 'Medium' THEN 2
        WHEN difficulty_level = 'Hard' THEN 3
    END;
```

### Get All Unique Products

```sql
SELECT DISTINCT product_name 
FROM questions 
ORDER BY product_name;
```

### Search Questions by Keyword

```sql
SELECT * 
FROM questions 
WHERE question ILIKE '%fraud%' 
ORDER BY product_name;
```

### Questions with and without explanations

```sql
SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN explanation != '' THEN 1 END) as with_explanation,
    COUNT(CASE WHEN explanation = '' THEN 1 END) as without_explanation
FROM questions;
```

### Get questions by product and difficulty with count

```sql
SELECT 
    product_name,
    difficulty_level,
    COUNT(*) as count
FROM questions
GROUP BY product_name, difficulty_level
ORDER BY product_name, difficulty_level;
```

---

## 📊 Sample Data Summary

| Product | Easy | Medium | Hard | Total |
|---------|------|--------|------|-------|
| FraudDefender | 2 | 2 | 1 | 5 |
| Credit Intelligence | 1 | 2 | 0 | 3 |
| Identity Verification | 1 | 1 | 1 | 3 |
| Data Services | 1 | 1 | 0 | 2 |
| Company | 2 | 1 | 1 | 4 |
| **Total** | **7** | **7** | **3** | **17** |

---

## 🔧 Python Integration Example

```python
import json
from db import get_questions_by_product_and_difficulty

# Get easy questions
questions = get_questions_by_product_and_difficulty('FraudDefender', 'Easy')

for q in questions:
    print(f"Question: {q['question']}")
    print(f"Options: {q['options']}")
    print(f"Correct Answer: {q['correct_answer']}")
    print(f"Explanation: {q['explanation']}\n")
```

---

## ⚠️ Important Notes

1. **Options Format:** Must be valid JSON array
   ```sql
   '["A. Option 1", "B. Option 2", "C. Option 3", "D. Option 4"]'
   ```

2. **Correct Answer:** Must be single letter (A, B, C, or D)
   ```sql
   'D'
   ```

3. **Explanation:** Should be detailed and educational
   ```sql
   'Clear explanation of why D is the correct answer...'
   ```

4. **Escaping Quotes:** Use double single quotes in SQL strings
   ```sql
   'Experian''s platform'  -- Correct
   'Experian's platform'   -- Wrong
   ```

5. **Encoding:** Use UTF-8 encoding for special characters

---

## 🚀 Running the Complete Setup

### All at Once:

```bash
psql -U postgres -d experian_kiosk -f setup_database.sql
```

### Step by Step in pgAdmin:

1. Create database: `CREATE DATABASE experian_kiosk;`
2. Open query tool in new database
3. Copy/paste CREATE TABLE statement
4. Execute
5. Copy/paste CREATE INDEX statements
6. Execute
7. Copy/paste INSERT statements
8. Execute
9. Run verification queries

---

## ✅ Verification Checklist

After setup, verify:

```sql
-- Should show 17
SELECT COUNT(*) FROM questions;

-- Should show 5 products
SELECT COUNT(DISTINCT product_name) FROM questions;

-- Should show 3 difficulty levels
SELECT COUNT(DISTINCT difficulty_level) FROM questions;

-- Should show all have explanations
SELECT COUNT(*) FROM questions WHERE explanation != '';

-- Should show no empty explanations
SELECT COUNT(*) FROM questions WHERE explanation = '';
```

Expected results:
```
Total questions: 17
Unique products: 5
Difficulty levels: 3
Questions with explanations: 17
Empty explanations: 0
```

---

## 🔄 Updating Questions

### Add a New Question

```sql
INSERT INTO questions 
(product_name, question, options, correct_answer, difficulty_level, explanation)
VALUES (
    'FraudDefender',
    'Your question here?',
    '["A. Option 1", "B. Option 2", "C. Option 3", "D. Option 4"]',
    'A',
    'Easy',
    'Your explanation here.'
);
```

### Update Question

```sql
UPDATE questions 
SET explanation = 'Updated explanation...'
WHERE id = 1;
```

### Delete Question

```sql
DELETE FROM questions WHERE id = 1;
```

---

## 📁 Database Backup

### Backup Database

```bash
pg_dump -U postgres -d experian_kiosk > backup.sql
```

### Restore Database

```bash
psql -U postgres -d experian_kiosk < backup.sql
```

---

## 🎯 Next Steps

1. ✅ Run `setup_database.sql` script
2. ✅ Verify data with provided queries
3. ✅ Run your application with `run_app.bat`
4. ✅ Test quiz functionality
5. ✅ Add more questions as needed

---

## 📞 Troubleshooting

### Error: Database already exists
```sql
DROP DATABASE IF EXISTS experian_kiosk;
CREATE DATABASE experian_kiosk;
```

### Error: Syntax error in JSON
Make sure options are valid JSON:
```sql
-- Correct
'["A. Option", "B. Option", "C. Option", "D. Option"]'

-- Wrong (missing quotes)
'[A. Option, B. Option, C. Option, D. Option]'
```

### Error: Incorrect answer format
Correct answer must be A, B, C, or D:
```sql
-- Correct
'A'

-- Wrong
'Option A'
```

---

## 📊 Sample Data Files

All sample data is in: `setup_database.sql`

Total: 17 sample questions across 5 product categories

---

**Created:** November 9, 2025  
**Status:** ✅ Ready to Use  
**File:** setup_database.sql

