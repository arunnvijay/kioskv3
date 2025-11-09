# Database Module for Experian Kiosk
# File: backend/db.py
# Purpose: Connect to PostgreSQL and fetch questions with explanations

from sqlalchemy import create_engine, text
from sqlalchemy.pool import NullPool
import os
from dotenv import load_dotenv
import json

# Load environment variables
load_dotenv()

# PostgreSQL Configuration
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "postgres")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_NAME = os.getenv("DB_NAME", "experian_kiosk")

# Connection string
DATABASE_URL = f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"

print(f"[DB] Attempting to connect to: {DB_HOST}:{DB_PORT}/{DB_NAME}")

try:
    # Create database engine with connection pooling
    engine = create_engine(
        DATABASE_URL,
        poolclass=NullPool,  # Disable connection pooling for simplicity
        echo=False  # Set to True for debugging SQL queries
    )
    
    # Test connection
    with engine.connect() as connection:
        result = connection.execute(text("SELECT 1"))
        print("[DB] ✅ PostgreSQL connection successful!")
        
except Exception as e:
    print(f"[DB] ❌ PostgreSQL connection failed: {str(e)}")
    print("[DB] Make sure PostgreSQL is running and credentials are correct")
    engine = None


# ============================================================================
# DATABASE SCHEMA MIGRATION
# ============================================================================
# To add the explanation column to an existing database, run this SQL:
#
# ALTER TABLE questions ADD COLUMN explanation TEXT DEFAULT '';
#
# Or create a new questions table with this schema:
#
# CREATE TABLE questions (
#     id SERIAL PRIMARY KEY,
#     product_name VARCHAR(255) NOT NULL,
#     question TEXT NOT NULL,
#     options JSON NOT NULL,
#     correct_answer VARCHAR(255) NOT NULL,
#     difficulty_level VARCHAR(50) NOT NULL,
#     explanation TEXT NOT NULL DEFAULT '',
#     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
# );
#
# CREATE INDEX idx_product ON questions(product_name);
# CREATE INDEX idx_difficulty ON questions(difficulty_level);
# ============================================================================


def get_questions_by_product(product_name: str):
    """
    Fetch all questions for a specific product from PostgreSQL
    
    Args:
        product_name: Name of the product (e.g., "Product_A", "Product_B")
    
    Returns:
        List of questions with all details including explanation
    """
    if not engine:
        return None
    
    try:
        with engine.connect() as connection:
            query = text("""
                SELECT 
                    id,
                    product_name,
                    question,
                    options,
                    correct_answer,
                    difficulty_level,
                    explanation
                FROM questions
                WHERE product_name = :product_name
                ORDER BY difficulty_level, id
            """)
            
            result = connection.execute(query, {"product_name": product_name})
            rows = result.fetchall()
            
            # Convert rows to list of dictionaries
            questions = []
            for row in rows:
                # Parse JSON strings for options
                options = json.loads(row[3]) if isinstance(row[3], str) else row[3]
                
                question_dict = {
                    "id": row[0],
                    "product_name": row[1],
                    "question": row[2],
                    "options": options,
                    "correct_answer": row[4],
                    "difficulty_level": row[5],
                    "explanation": row[6] or ""  # Default to empty string if None
                }
                questions.append(question_dict)
            
            print(f"[DB] ✅ Fetched {len(questions)} questions for product: {product_name}")
            return questions
            
    except Exception as e:
        print(f"[DB] ❌ Error fetching questions: {str(e)}")
        return None


def get_questions_by_product_and_difficulty(product_name: str, difficulty_level: str):
    """
    Fetch questions for a specific product and difficulty level
    
    Args:
        product_name: Name of the product (e.g., "Product_A")
        difficulty_level: Difficulty level (e.g., "Easy", "Medium", "Hard")
    
    Returns:
        List of questions matching the criteria with explanations
    """
    if not engine:
        return None
    
    try:
        with engine.connect() as connection:
            query = text("""
                SELECT 
                    id,
                    product_name,
                    question,
                    options,
                    correct_answer,
                    difficulty_level,
                    explanation
                FROM questions
                WHERE product_name = :product_name 
                AND difficulty_level = :difficulty_level
                ORDER BY id
            """)
            
            result = connection.execute(query, {
                "product_name": product_name,
                "difficulty_level": difficulty_level
            })
            rows = result.fetchall()
            
            # Convert rows to list of dictionaries
            questions = []
            for row in rows:
                options = json.loads(row[3]) if isinstance(row[3], str) else row[3]
                
                question_dict = {
                    "id": row[0],
                    "product_name": row[1],
                    "question": row[2],
                    "options": options,
                    "correct_answer": row[4],
                    "difficulty_level": row[5],
                    "explanation": row[6] or ""  # Default to empty string if None
                }
                questions.append(question_dict)
            
            print(f"[DB] ✅ Fetched {len(questions)} {difficulty_level} questions for {product_name}")
            return questions
            
    except Exception as e:
        print(f"[DB] ❌ Error fetching difficulty-filtered questions: {str(e)}")
        return None


def get_question_by_id(question_id: int):
    """
    Fetch a specific question by ID
    
    Args:
        question_id: The question ID
    
    Returns:
        Dictionary with question details including explanation, or None if not found
    """
    if not engine:
        return None
    
    try:
        with engine.connect() as connection:
            query = text("""
                SELECT 
                    id,
                    product_name,
                    question,
                    options,
                    correct_answer,
                    difficulty_level,
                    explanation
                FROM questions
                WHERE id = :question_id
            """)
            
            result = connection.execute(query, {"question_id": question_id})
            row = result.fetchone()
            
            if not row:
                print(f"[DB] ⚠️  Question with ID {question_id} not found")
                return None
            
            options = json.loads(row[3]) if isinstance(row[3], str) else row[3]
            
            question_dict = {
                "id": row[0],
                "product_name": row[1],
                "question": row[2],
                "options": options,
                "correct_answer": row[4],
                "difficulty_level": row[5],
                "explanation": row[6] or ""  # Default to empty string if None
            }
            
            print(f"[DB] ✅ Fetched question ID: {question_id}")
            return question_dict
            
    except Exception as e:
        print(f"[DB] ❌ Error fetching question: {str(e)}")
        return None


def get_all_products():
    """
    Fetch all unique product names from the database
    
    Returns:
        List of product names
    """
    if not engine:
        return None
    
    try:
        with engine.connect() as connection:
            query = text("""
                SELECT DISTINCT product_name
                FROM questions
                ORDER BY product_name
            """)
            
            result = connection.execute(query)
            products = [row[0] for row in result.fetchall()]
            
            print(f"[DB] ✅ Found {len(products)} unique products")
            return products
            
    except Exception as e:
        print(f"[DB] ❌ Error fetching products: {str(e)}")
        return None


def verify_answer(question_id: int, user_answer: str):
    """
    Verify if the user's answer is correct and return the explanation
    
    Args:
        question_id: The question ID
        user_answer: The user's selected answer (e.g., "A", "B", "C", "D")
    
    Returns:
        Dictionary with:
        - is_correct: Boolean indicating if answer is correct
        - correct_answer: The correct answer
        - explanation: Explanation of the correct answer
    """
    question = get_question_by_id(question_id)
    
    if not question:
        return {
            "is_correct": False,
            "correct_answer": None,
            "explanation": "Question not found"
        }
    
    is_correct = user_answer.upper() == question["correct_answer"].upper()
    
    return {
        "is_correct": is_correct,
        "correct_answer": question["correct_answer"],
        "explanation": question["explanation"],
        "question": question["question"]
    }


def test_database_connection():
    """
    Test database connection and return status
    
    Returns:
        Dictionary with connection status and details
    """
    if not engine:
        return {
            "connected": False,
            "message": "PostgreSQL engine not initialized"
        }
    
    try:
        with engine.connect() as connection:
            # Get database info
            result = connection.execute(text("""
                SELECT 
                    version(),
                    current_database(),
                    current_user
            """))
            
            row = result.fetchone()
            
            # Check if questions table exists
            table_check = connection.execute(text("""
                SELECT EXISTS (
                    SELECT 1 FROM information_schema.tables 
                    WHERE table_schema = 'public' AND table_name = 'questions'
                )
            """))
            tables_exist = table_check.fetchone()[0]
            
            # Check if explanation column exists
            explanation_check = connection.execute(text("""
                SELECT EXISTS (
                    SELECT 1 FROM information_schema.columns 
                    WHERE table_schema = 'public' 
                    AND table_name = 'questions' 
                    AND column_name = 'explanation'
                )
            """))
            explanation_exists = explanation_check.fetchone()[0]
            
            question_count = 0
            if tables_exist:
                count_result = connection.execute(text("SELECT COUNT(*) FROM questions"))
                question_count = count_result.fetchone()[0]
            
            return {
                "connected": True,
                "database": row[1],
                "user": row[2],
                "postgres_version": row[0][:50],
                "questions_table_exists": tables_exist,
                "explanation_column_exists": explanation_exists,
                "total_questions": question_count,
                "message": "✅ All systems ready!" if (tables_exist and explanation_exists) else "⚠️ Schema migration needed"
            }
            
    except Exception as e:
        return {
            "connected": False,
            "message": f"Connection test failed: {str(e)}"
        }


# Test connection on module load
if __name__ == "__main__":
    print("\n" + "="*60)
    print("DATABASE CONNECTION TEST")
    print("="*60)
    status = test_database_connection()
    for key, value in status.items():
        print(f"{key}: {value}")
    print("="*60 + "\n")