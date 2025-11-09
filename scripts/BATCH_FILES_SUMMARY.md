# 🪟 Windows Batch Files - Complete Package

## 📦 What You Get

I've created **4 batch files** + **2 guides** to make Windows setup super easy for your team.

---

## 📁 Files Created

### **Batch Files (4 files)**

| File | Size | Purpose | Usage |
|------|------|---------|-------|
| `setup_environment.bat` | 5 KB | Complete environment setup | First time only |
| `run_app.bat` | 3 KB | Start the application | Every day |
| `run_migration.bat` | 3 KB | Run database migration | When needed |
| `activate_env.bat` | 1 KB | Activate virtual environment | Manual development |

### **Documentation (2 files)**

| File | Purpose |
|------|---------|
| `BATCH_FILES_GUIDE.md` | Comprehensive guide (5000+ words) |
| `BATCH_FILES_QUICK_REFERENCE.txt` | Quick reference card |

---

## 🚀 How Your Team Uses Them

### **First Time Setup** (Do Once)
```
1. Double-click: setup_environment.bat
2. Wait ~2-3 minutes
3. Edit .env file with database password
4. Done! ✅
```

### **Daily Use** (Every Time)
```
1. Double-click: run_app.bat
2. Wait for "APPLICATION RUNNING"
3. Open: http://localhost:5000
4. Use the kiosk!
```

---

## 📋 What Each Batch File Does

### 1. **setup_environment.bat** ⭐ FIRST RUN THIS

**Purpose:** Complete environment setup for first time

**What it does:**
- ✅ Checks if Python is installed
- ✅ Checks if PostgreSQL is installed
- ✅ Creates Python virtual environment
- ✅ Installs all dependencies from requirements.txt
- ✅ Creates .env configuration file
- ✅ Runs database migration
- ✅ Provides helpful instructions

**Output Example:**
```
[1/6] Checking Python installation...
[OK] Python 3.9.0 found!

[2/6] Checking Git installation...
[OK] git version 2.32.0 found!

[3/6] Checking PostgreSQL installation...
[OK] psql (PostgreSQL) 13.0 found!

[4/6] Creating Python virtual environment...
[OK] Virtual environment created!

[5/6] Installing dependencies...
[OK] Dependencies installed!

[6/6] Setting up configuration files...
[OK] .env file created!

============================================================================
SETUP COMPLETE!
============================================================================
```

**Run command:** Double-click the file or `setup_environment.bat`

**Time:** ~2-3 minutes

---

### 2. **run_app.bat** ⭐ USE THIS DAILY

**Purpose:** Start the Experian Kiosk application

**What it does:**
- ✅ Activates virtual environment
- ✅ Checks configuration
- ✅ Tests database connection
- ✅ Starts Flask/FastAPI application
- ✅ Shows access URL

**Output Example:**
```
[1/4] Activating virtual environment...
[OK] Virtual environment activated

[2/4] Checking configuration...
[OK] Configuration file found

[3/4] Testing database connection...
[OK] Database connection successful

[4/4] Starting Experian Kiosk...

============================================================================
APPLICATION RUNNING
============================================================================

Access the kiosk at: http://localhost:5000

Default credentials (for testing):
  Username: admin
  Password: admin

Press Ctrl+C to stop the application
```

**Run command:** Double-click the file or `run_app.bat`

**Time:** ~10 seconds startup

**Access:** http://localhost:5000

**Stop:** Press Ctrl+C in command window

---

### 3. **run_migration.bat** ⭐ WHEN DATABASE NEEDS RESET

**Purpose:** Run database migration and setup

**What it does:**
- ✅ Activates virtual environment
- ✅ Checks .env configuration
- ✅ Runs migrate_db.py
- ✅ Creates/updates database schema
- ✅ Adds explanation column
- ✅ Tests database connection

**Output Example:**
```
[1/3] Activating virtual environment...
[OK] Virtual environment activated

[2/3] Checking configuration...
[OK] Configuration file found

[3/3] Running database migration...

======================================
DATABASE MIGRATION
======================================
[DB] Connected to localhost:5432/experian_kiosk
[DB] ✅ PostgreSQL connection successful!
[DB] ✅ Fetched questions...

============================================================================
DATABASE SETUP COMPLETE!
============================================================================
```

**Run command:** Double-click the file or `run_migration.bat`

**Time:** ~1 minute

---

### 4. **activate_env.bat** ⭐ FOR MANUAL DEVELOPMENT

**Purpose:** Activate Python virtual environment

**What it does:**
- ✅ Checks if virtual environment exists
- ✅ Activates virtual environment
- ✅ Shows helpful commands
- ✅ Keeps command window open

**Output Example:**
```
Activating virtual environment...

Virtual environment activated!
You can now use Python and installed packages.

Quick commands:
  - cd backend
  - python db.py          (Test database connection)
  - python app.py         (Start the application)
  - deactivate            (Deactivate virtual environment)
```

**Run command:** Double-click the file or `activate_env.bat`

**Time:** Instant

**After running:**
- Can type Python commands
- Can navigate and run scripts
- Type `deactivate` to exit

---

## 📂 File Placement

All batch files should be in the **project root folder**:

```
experian-kiosk/
├── setup_environment.bat    ← HERE
├── run_app.bat              ← HERE
├── run_migration.bat        ← HERE
├── activate_env.bat         ← HERE
├── requirements.txt
├── .env (created after setup)
│
├── backend/
│   ├── db.py
│   ├── migrate_db.py
│   ├── app.py
│   └── ...
│
└── frontend/
    ├── index.html
    └── dashboard.html
```

---

## ⚙️ Prerequisites for Your Team

Before running batch files, team members need:

### **Required:**
1. **Python 3.7+**
   - Download: https://www.python.org/downloads/
   - ⚠️ IMPORTANT: Check "Add Python to PATH" during install
   - Verify: Open Command Prompt, type `python --version`

2. **PostgreSQL 10+**
   - Download: https://www.postgresql.org/download/windows/
   - Create database: `experian_kiosk`
   - Start the service
   - Verify: `psql --version` in Command Prompt

### **Recommended:**
- **Git** for version control
  - Download: https://git-scm.com/download/win

---

## 🎯 Step-by-Step for Your Team

### **Step 1: First Time Setup (5 minutes)**

```
1. Extract the project to a folder
2. Right-click: setup_environment.bat
3. Select: "Run as Administrator"
4. Watch the progress in console window
5. When you see "SETUP COMPLETE!", press any key
6. Edit .env file:
   - Open with Notepad
   - Change DB_PASSWORD to your PostgreSQL password
   - Save
7. Done!
```

### **Step 2: Daily Use (2 seconds)**

```
1. Double-click: run_app.bat
2. Wait for "APPLICATION RUNNING" message
3. Open browser: http://localhost:5000
4. Login: admin / admin
5. Use the kiosk!
```

### **Step 3: Stop Application**

```
1. In the command window showing "APPLICATION RUNNING"
2. Press: Ctrl+C
3. Type: Y
4. Press: Enter
5. Done!
```

---

## 🐛 Common Issues & Fixes

### **Error: "Python is not installed"**
```
Fix:
1. Download Python from python.org
2. During install, CHECK "Add Python to PATH"
3. Restart computer
4. Try again
```

### **Error: "PostgreSQL is not installed"**
```
Fix:
1. Download PostgreSQL from postgresql.org
2. Install it
3. Start PostgreSQL service (Windows Services)
4. Try again
```

### **Error: "Virtual environment activation failed"**
```
Fix:
1. Delete the venv folder
2. Run setup_environment.bat again
```

### **Error: "Database connection failed"**
```
Fix:
1. Make sure PostgreSQL is running
2. Check .env has correct password
3. Check database "experian_kiosk" exists
4. Try again
```

---

## 📋 How to Create Requirements.txt

If requirements.txt doesn't exist, create it in project root with:

```txt
SQLAlchemy==2.0.0
psycopg2-binary==2.9.0
flask==2.3.0
python-dotenv==1.0.0
requests==2.31.0
```

---

## 🔒 .env File Guide

After setup, edit .env with Notepad:

```env
# Update these with your settings
DB_USER=postgres
DB_PASSWORD=your_postgresql_password
DB_HOST=localhost
DB_PORT=5432
DB_NAME=experian_kiosk

# Update for production
SECRET_KEY=change_this_string_in_production
DEBUG=True
APP_ENV=development

# Update as needed
OLLAMA_HOST=http://localhost:11434
OLLAMA_MODEL=your_model_name
```

**⚠️ Important:** Don't commit .env to GitHub - it has passwords!

---

## ✅ Verification Checklist

After running setup, verify:

```
✓ setup_environment.bat completed without errors
✓ .env file was created
✓ .env file was edited with database password
✓ run_app.bat shows "APPLICATION RUNNING"
✓ Can open http://localhost:5000 in browser
✓ Can login with admin / admin
✓ Can see Challenge Hub dashboard
✓ Database connection status is OK
```

If all checks pass, everything is ready!

---

## 📝 Additional Documentation

These files work best with:

- **DB_UPDATES_GUIDE.md** - Database details
- **QUICK_REFERENCE.md** - Quick lookup
- **IMPLEMENTATION_CHECKLIST.md** - Full setup guide

---

## 🚀 Production vs Development

### **Development Mode**
```
DEBUG=True
APP_ENV=development
```
- Auto-reloads on code changes
- Shows errors in browser
- Easier debugging

### **Production Mode**
```
DEBUG=False
APP_ENV=production
SECRET_KEY=very_long_random_string
```
- No debug info shown
- More secure
- Better performance

---

## 💡 Pro Tips

1. **Create a shortcut** to batch files for quick access
2. **Run as Administrator** if getting permission errors
3. **Keep Command Window open** to see any errors
4. **Edit .env file FIRST** after setup
5. **Always start with run_app.bat** - don't skip setup
6. **PostgreSQL must be running** - always check Services

---

## 📞 Support

If your team encounters issues:

1. Read the error message in the command window
2. Check **BATCH_FILES_GUIDE.md** Troubleshooting section
3. Check prerequisites are installed
4. Run as Administrator if needed
5. Try again

---

## 🎯 Summary

Your team now has:

✅ **setup_environment.bat** - Automated setup  
✅ **run_app.bat** - Daily use  
✅ **run_migration.bat** - Database management  
✅ **activate_env.bat** - Manual development  
✅ **BATCH_FILES_GUIDE.md** - Comprehensive guide  
✅ **BATCH_FILES_QUICK_REFERENCE.txt** - Quick ref  

**All they need to do:**
1. Double-click setup_environment.bat
2. Edit .env
3. Double-click run_app.bat
4. Use at http://localhost:5000

**Done! 🎉**

---

## 📌 Important Notes

- ⚠️ Batch files must be in project root
- ⚠️ Keep .env file safe (has passwords)
- ⚠️ PostgreSQL service must be running
- ⚠️ Python must be in PATH
- ⚠️ Don't edit batch files unless you know what you're doing

---

**Version:** 1.0  
**Created:** November 9, 2025  
**For:** Experian Knowledge Hub Kiosk (UST Technopark)  
**Status:** ✅ Production Ready

