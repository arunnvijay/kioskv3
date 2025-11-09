# Complete Backend Application for Experian Kiosk MVP with PostgreSQL
# File: backend/app.py

from fastapi import FastAPI, HTTPException
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
from fastapi.middleware.cors import CORSMiddleware
import os
import sys
from pathlib import Path
import random

# Add current directory to Python path
current_dir = Path(__file__).parent
sys.path.append(str(current_dir))

# Import authentication module
from auth import auth_router

# Import database module
try:
    from db import get_questions_by_product, get_questions_by_product_and_difficulty, get_all_products, test_database_connection
    DB_AVAILABLE = True
except ImportError:
    print("[WARNING] Database module not found. Questions will use mock data.")
    DB_AVAILABLE = False

# Create FastAPI application
app = FastAPI(
    title="Experian Kiosk MVP",
    description="Secure business knowledge and quiz system with PostgreSQL integration",
    version="1.0.0"
)

# Configure CORS for development
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Configure appropriately for production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include authentication router
app.include_router(auth_router)

# Static file paths
frontend_dir = current_dir.parent / "frontend"
static_assets_dir = frontend_dir / "assets"
pages_dir = frontend_dir / "pages"

# Serve static assets (CSS, JS, images)
if static_assets_dir.exists():
    app.mount("/assets", StaticFiles(directory=str(static_assets_dir)), name="assets")

# Health check endpoint
@app.get("/health")
async def health_check():
    """Health check endpoint"""
    db_status = test_database_connection() if DB_AVAILABLE else {"connected": False}
    
    return {
        "status": "healthy",
        "service": "Experian Kiosk MVP",
        "version": "1.0.0",
        "authentication": "employee_id",
        "database": db_status.get("connected", False),
        "database_message": db_status.get("message", "Database not configured")
    }

# API status endpoint
@app.get("/api/status")
async def api_status():
    """API status endpoint"""
    db_status = test_database_connection() if DB_AVAILABLE else {"connected": False}
    
    return {
        "api": "running",
        "authentication": "employee_id_enabled",
        "database_connected": db_status.get("connected", False),
        "database_questions": db_status.get("total_questions", 0),
        "features": ["quiz", "session_management", "user_tracking", "postgresql_integration"]
    }

# ============================================================================
# NEW: Questions API Endpoints (PostgreSQL Integration)
# ============================================================================

@app.get("/api/questions")
async def get_questions(product: str = None):
    """
    Fetch all questions for a specific product from PostgreSQL
    
    Query Parameters:
        product (str): Product name (e.g., "Product_A", "Product_B")
    
    Returns:
        List of questions with all difficulties
    """
    if not DB_AVAILABLE:
        return {
            "error": "Database not available",
            "message": "PostgreSQL is not connected. Check your connection settings.",
            "questions": []
        }
    
    if not product:
        return {
            "error": "Missing parameter",
            "message": "Please provide 'product' query parameter",
            "questions": []
        }
    
    try:
        questions = get_questions_by_product(product)
        
        if questions is None:
            return {
                "error": "Database error",
                "message": f"Could not fetch questions for product: {product}",
                "questions": []
            }
        
        if len(questions) == 0:
            return {
                "error": "No questions found",
                "message": f"No questions found for product: {product}",
                "questions": []
            }
        
        return {
            "success": True,
            "product": product,
            "total_questions": len(questions),
            "questions": questions
        }
        
    except Exception as e:
        print(f"[ERROR] Error fetching questions: {str(e)}")
        return {
            "error": "Server error",
            "message": str(e),
            "questions": []
        }


@app.get("/api/quiz/questions")
async def get_quiz_questions(product: str = None):
    """
    Get quiz questions for a specific product
    Combines 2 Easy + 2 Medium + 1 Hard questions
    
    Query Parameters:
        product (str): Product name
    
    Returns:
        Exactly 5 questions (2 Easy, 2 Medium, 1 Hard) with explanations
    """
    if not DB_AVAILABLE:
        return {
            "error": "Database not available",
            "message": "PostgreSQL is not connected",
            "questions": []
        }
    
    if not product:
        return {
            "error": "Missing parameter",
            "message": "Please provide 'product' query parameter"
        }
    
    try:
        # Fetch questions by difficulty level
        easy_questions = get_questions_by_product_and_difficulty(product, "Easy")
        medium_questions = get_questions_by_product_and_difficulty(product, "Medium")
        hard_questions = get_questions_by_product_and_difficulty(product, "Hard")
        
        # Check if we have enough questions
        if not easy_questions or len(easy_questions) < 2:
            return {
                "error": "Not enough Easy questions",
                "message": f"Product {product} has insufficient Easy questions",
                "questions": []
            }
        
        if not medium_questions or len(medium_questions) < 2:
            return {
                "error": "Not enough Medium questions",
                "message": f"Product {product} has insufficient Medium questions",
                "questions": []
            }
        
        if not hard_questions or len(hard_questions) < 1:
            return {
                "error": "Not enough Hard questions",
                "message": f"Product {product} has insufficient Hard questions",
                "questions": []
            }
        
        # Select random questions: 2 Easy, 2 Medium, 1 Hard
        selected_questions = (
            random.sample(easy_questions, 2) +
            random.sample(medium_questions, 2) +
            random.sample(hard_questions, 1)
        )
        
        # Shuffle so they don't appear in difficulty order
        random.shuffle(selected_questions)
        
        # Remove IDs and product names for frontend
        # IMPORTANT: Include explanation field for feedback
        quiz_questions = []
        for i, q in enumerate(selected_questions):
            quiz_questions.append({
                "question_number": i + 1,
                "question": q["question"],
                "options": q["options"],
                "correct_answer": q["correct_answer"],
                "difficulty_level": q["difficulty_level"],
                "explanation": q.get("explanation", "")
            })
        
        print(f"[QUIZ] Generated quiz for {product}: 2 Easy, 2 Medium, 1 Hard")
        
        return {
            "success": True,
            "product": product,
            "total_questions": len(quiz_questions),
            "pass_percentage": 80,  # 4 out of 5 correct = 80%
            "questions": quiz_questions
        }
        
    except Exception as e:
        print(f"[ERROR] Error generating quiz: {str(e)}")
        return {
            "error": "Server error",
            "message": str(e),
            "questions": []
        }


@app.get("/api/products")
async def get_products_list():
    """
    Get list of all available products from database
    
    Returns:
        List of product names
    """
    if not DB_AVAILABLE:
        return {
            "error": "Database not available",
            "products": []
        }
    
    try:
        products = get_all_products()
        
        if products is None:
            return {
                "error": "Could not fetch products",
                "products": []
            }
        
        return {
            "success": True,
            "total_products": len(products),
            "products": products
        }
        
    except Exception as e:
        print(f"[ERROR] Error fetching products: {str(e)}")
        return {
            "error": "Server error",
            "message": str(e),
            "products": []
        }


# ============================================================================
# HTML Page Routes
# ============================================================================

# Serve HTML pages
@app.get("/")
async def serve_login():
    """Serve the login page"""
    login_file = pages_dir / "index.html"
    if login_file.exists():
        return FileResponse(str(login_file))
    else:
        raise HTTPException(status_code=404, detail="Login page not found")

@app.get("/index.html")
async def serve_login_alt():
    """Alternative route for login page"""
    return await serve_login()

@app.get("/dashboard.html")
async def serve_dashboard():
    """Serve the dashboard page"""
    dashboard_file = pages_dir / "dashboard.html"
    if dashboard_file.exists():
        return FileResponse(str(dashboard_file))
    else:
        raise HTTPException(status_code=404, detail="Dashboard page not found")

@app.get("/quiz.html")
async def serve_quiz():
    """Serve the quiz page"""
    quiz_file = pages_dir / "quiz.html"
    if quiz_file.exists():
        return FileResponse(str(quiz_file))
    else:
        raise HTTPException(status_code=404, detail="Quiz page not found")

# 404 handler for other routes
@app.exception_handler(404)
async def not_found_handler(request, exc):
    """Redirect 404s to login page"""
    return FileResponse(str(pages_dir / "index.html"))


if __name__ == "__main__":
    import uvicorn
    
    print("\n" + "="*70)
    print("🚀 STARTING EXPERIAN KIOSK MVP SERVER WITH POSTGRESQL")
    print("="*70)
    print(f"📁 Frontend directory: {frontend_dir}")
    print(f"📄 Serving pages from: {pages_dir}")
    print(f"🎨 Static assets from: {static_assets_dir}")
    print("="*70)
    print("🌐 Server will be available at:")
    print("   • http://127.0.0.1:8000")
    print("   • http://localhost:8000")
    print("="*70)
    print("🔐 Authentication Type: EMPLOYEE ID (U##### or ######)")
    print("="*70)
    print("📚 API Endpoints Available:")
    print("   • POST /api/auth/login - Employee ID login")
    print("   • GET /api/questions?product=ProductName - Fetch all questions")
    print("   • GET /api/quiz/questions?product=ProductName - Quiz (2E+2M+1H)")
    print("   • GET /api/products - List all products")
    print("   • GET /health - Health check")
    print("   • GET /api/status - API status")
    print("="*70)
    
    # Test database connection
    if DB_AVAILABLE:
        print("\n🔍 DATABASE CONNECTION TEST:")
        status = test_database_connection()
        for key, value in status.items():
            print(f"   {key}: {value}")
        print("="*70)
    else:
        print("\n⚠️  DATABASE NOT CONFIGURED")
        print("   Install 'psycopg2' and configure DB settings in .env")
        print("="*70)
    
    print()
    
    uvicorn.run(
        "app:app",
        host="127.0.0.1",
        port=8000,
        reload=True,
        log_level="info"
    )
