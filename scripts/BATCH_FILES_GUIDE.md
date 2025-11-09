# 🪟 Windows Batch Files - Setup Guide

## 📋 Overview

These batch files automate the setup and running of the Experian Kiosk on Windows systems. Your team can simply double-click these files instead of typing commands manually.

---

## 📦 Batch Files Provided

### 1. **setup_environment.bat** - FIRST RUN THIS
- **Purpose:** Complete environment setup
- **What it does:**
  - ✅ Checks Python installation
  - ✅ Checks PostgreSQL installation
  - ✅ Creates virtual environment
  - ✅ Installs dependencies
  - ✅ Creates .env file
  - ✅ Runs database migration
- **Run:** Once, when first setting up project
- **Time:** ~2-3 minutes

### 2. **run_migration.bat** - Setup Database
- **Purpose:** Run database migration
- **What it does:**
  - ✅ Activates virtual environment
  - ✅ Checks .env configuration
  - ✅ Runs migrate_db.py
  - ✅ Tests database connection
- **Run:** After changing database settings, or to reset database
- **Time:** ~1 minute

### 3. **activate_env.bat** - Manual Development
- **Purpose:** Activate Python virtual environment
- **What it does:**
  - ✅ Activates virtual environment
  - ✅ Shows helpful commands
- **Run:** When you want manual control
- **Time:** Instant
- **After running, you can:**
  ```bash
  cd backend
  python app.py
  ```

### 4. **run_app.bat** - Start Application
- **Purpose:** Start the Experian Kiosk
- **What it does:**
  - ✅ Activates virtual environment
  - ✅ Tests database connection
  - ✅ Starts the application
- **Run:** Every time you want to use the kiosk
- **Time:** ~10 seconds startup
- **After running, access:** http://localhost:5000

---

## 🚀 Quick Start for Your Team

### **First Time Setup** (5 minutes)

```
1. Extract project folder
2. Double-click: setup_environment.bat
3. Wait for it to complete (shows "SETUP COMPLETE!")
4. Read and follow instructions on screen
5. Done! ✅
```

### **Daily Use** (2 seconds)

```
1. Double-click: run_app.bat
2. Wait for "APPLICATION RUNNING" message
3. Open browser: http://localhost:5000
4. Done! ✅
```

### **Run Database Migration** (1 minute)

```
1. Double-click: run_migration.bat
2. Wait for "DATABASE SETUP COMPLETE!" message
3. Done! ✅
```

---

## 📁 How to Use - Step by Step

### **Step 1: First Time Setup**

**File:** `setup_environment.bat`

```
1. Double-click the file
2. Command window opens
3. Watch as it checks Python, Git, PostgreSQL
4. Virtual environment is created
5. Dependencies are installed
6. .env file is created
7. Press ANY KEY when prompted to run database migration
8. Database migration runs
9. You see "SETUP COMPLETE!" at the end
10. Press any key to close
```

**IMPORTANT AFTER THIS STEP:**
- Edit `.env` file with your database credentials
- Open in notepad and update:
  ```
  DB_PASSWORD=your_actual_password
  OLLAMA_MODEL=your_model_name
  SECRET_KEY=change_this_in_production
  ```

---

### **Step 2: Run the Application**

**File:** `run_app.bat`

```
1. Double-click the file
2. Command window opens
3. Virtual environment activates
4. Configuration checked
5. Database connection tested
6. Application starts
7. You see "APPLICATION RUNNING"
8. See "Access the kiosk at: http://localhost:5000"
```

**NOW:**
- Open browser: `http://localhost:5000`
- Login with: `admin` / `admin`
- Use the kiosk!

**TO STOP:**
- Press `Ctrl+C` in the command window
- Type `Y` and press Enter

---

### **Step 3: (Optional) Manual Development**

**File:** `activate_env.bat`

```
1. Double-click the file
2. Command window opens and stays open
3. Virtual environment is activated
4. You can now type Python commands
```

**Now you can:**
```bash
cd backend
python db.py              # Test database
python app.py             # Start app manually
deactivate               # Exit virtual environment
```

---

## ⚙️ Prerequisites

Before your team runs these batch files, they need:

### **Required:**
- ✅ **Python 3.7+** installed and added to PATH
  - Download: https://www.python.org/downloads/
  - **CHECK:** "Add Python to PATH" during install
  - Verify: Open Command Prompt, type `python --version`

- ✅ **PostgreSQL 10+** installed and running
  - Download: https://www.postgresql.org/download/windows/
  - Create database: `experian_kiosk`
  - Verify: `psql --version` in Command Prompt

### **Recommended:**
- 📌 **Git** for version control
  - Download: https://git-scm.com/download/win

### **Files Needed in Project Folder:**
- ✅ `db.py` (in backend/)
- ✅ `migrate_db.py` (in backend/)
- ✅ `requirements.txt` (in root)
- ✅ `.env.example` (in root) - optional but helpful
- ✅ These batch files (in root)

---

## 🐛 Troubleshooting

### Problem: "Python is not installed or not in PATH!"

**Solution:**
1. Install Python from https://www.python.org/
2. **Important:** Check "Add Python to PATH" during installation
3. Restart your computer
4. Try again

**Quick Fix:**
```bash
# In Command Prompt:
python --version
```

If that works, the issue is solved.

---

### Problem: "PostgreSQL is not installed or not in PATH"

**Solution:**
1. Install PostgreSQL from https://www.postgresql.org/download/windows/
2. Add to PATH:
   - Open System Properties
   - Environment Variables
   - Add PostgreSQL bin folder to PATH (usually: `C:\Program Files\PostgreSQL\14\bin`)
3. Restart computer
4. Try again

**To verify:**
```bash
psql --version
```

---

### Problem: "Virtual environment activation failed"

**Solution:**
```bash
# Delete the broken environment
rmdir /s venv

# Run setup again
setup_environment.bat
```

---

### Problem: "Database migration failed - connection error"

**Solution:**
1. Make sure PostgreSQL is running:
   - Windows Search → "Services"
   - Find "postgresql-x64-14" (or your version)
   - Right-click → "Start" if stopped

2. Check .env file has correct credentials:
   ```
   DB_USER=postgres
   DB_PASSWORD=your_postgresql_password
   DB_HOST=localhost
   DB_PORT=5432
   ```

3. Try again

---

### Problem: "requirements.txt not found"

**Solution:**
Create `requirements.txt` in project root with:
```
SQLAlchemy==2.0.0
psycopg2-binary==2.9.0
flask==2.3.0
python-dotenv==1.0.0
requests==2.31.0
```

---

## 📋 What Each Batch File Does (Detailed)

### `setup_environment.bat`

```
1. Checks if Python installed → If not, stops and gives download link
2. Checks if Git installed → Warns if missing (optional)
3. Checks if PostgreSQL installed → Warns if missing (required)
4. Creates venv folder with Python virtual environment
5. Activates virtual environment
6. Upgrades pip
7. Installs requirements.txt
8. Copies .env.example to .env (if exists)
9. Creates basic .env (if no example)
10. Runs backend/migrate_db.py
11. Shows success message with next steps
```

**Result:** Ready to run application

---

### `run_migration.bat`

```
1. Checks if venv exists → If not, tells user to run setup
2. Activates virtual environment
3. Checks if .env exists → If not, tells user to create it
4. Checks if backend/migrate_db.py exists
5. Runs python backend/migrate_db.py
6. Tests database connection with db.py
7. Shows success message
```

**Result:** Database is ready with explanation column

---

### `run_app.bat`

```
1. Checks if venv exists → If not, tells user to run setup
2. Activates virtual environment
3. Checks if .env exists → If not, tells user to create it
4. Tests database connection
5. Shows connection status
6. Runs python backend/app.py
7. Shows "APPLICATION RUNNING" message
```

**Result:** Application running on http://localhost:5000

---

### `activate_env.bat`

```
1. Checks if venv exists → If not, tells user to run setup
2. Activates virtual environment
3. Shows helpful commands
4. Leaves command window open for manual commands
```

**Result:** You can type Python commands manually

---

## 💻 Command Prompt vs Batch Files

### Using Batch Files (Easy) ✅
```
Double-click file → Wait → Done!
No typing needed
Perfect for non-technical users
```

### Using Command Prompt (Manual) ⚙️
```bash
# Activate environment
venv\Scripts\activate.bat

# Run migration
python backend/migrate_db.py

# Start app
python backend/app.py
```

**Result:** Same thing, but more work

---

## 📝 .env File Guide

After running `setup_environment.bat`, you get `.env` file.

Edit it with Notepad. Update these values:

```env
# REQUIRED - Change these!
DB_PASSWORD=your_actual_postgresql_password
DB_NAME=experian_kiosk

# IMPORTANT - Change for production
SECRET_KEY=change_this_to_random_string_in_production

# OPTIONAL - Update as needed
OLLAMA_MODEL=your_model_name
APP_ENV=development
DEBUG=True
```

**Where to find it:**
- Windows Explorer → Project folder → Right-click .env → Open with Notepad

**Don't commit to GitHub!**
- .env contains passwords - keep it local
- Use .env.example for template

---

## ✅ Verification Steps

After setup, your team should verify everything works:

### **Check 1: Python Virtual Environment**
```bash
# Should show path to venv Python
where python
```

### **Check 2: Database Connection**
```bash
# In backend folder:
python db.py
# Should show connection successful
```

### **Check 3: Application Starts**
```bash
python app.py
# Should show "Running on http://localhost:5000"
```

### **Check 4: Access Web Interface**
```
Open browser: http://localhost:5000
Login: admin / admin
Should see Challenge Hub dashboard
```

---

## 🎯 File Placement

These batch files should be in the **project root folder**:

```
experian-kiosk/
├── setup_environment.bat    ← Here
├── run_app.bat              ← Here
├── run_migration.bat        ← Here
├── activate_env.bat         ← Here
├── .env                     (Created after setup)
├── requirements.txt         (Must exist)
│
├── backend/
│   ├── db.py
│   ├── migrate_db.py
│   ├── app.py
│   └── ...
│
├── frontend/
│   ├── index.html
│   ├── dashboard.html
│   └── ...
```

---

## 🔄 Normal Development Workflow

### **Every Day:**

```
1. Start Day:
   - Double-click: run_app.bat
   - Wait for "APPLICATION RUNNING"
   - Open: http://localhost:5000

2. Develop:
   - Make code changes
   - Application auto-reloads (if Flask debug mode on)

3. Stop:
   - Press Ctrl+C in command window
   - Type Y and press Enter
```

### **If Database Changes:**

```
1. Stop the app (Ctrl+C)
2. Double-click: run_migration.bat
3. Wait for "DATABASE SETUP COMPLETE!"
4. Double-click: run_app.bat
5. Continue
```

---

## 📞 Common Questions

### Q: Can I delete the batch files after using them?
**A:** No, keep them! Your team needs them to run the app.

### Q: Do I need to run setup_environment.bat every time?
**A:** No, only the first time. After that, just use run_app.bat

### Q: What if I get an "access denied" error?
**A:** Run Command Prompt as Administrator:
- Right-click Command Prompt
- Select "Run as administrator"
- Then double-click the batch file

### Q: Can I put these batch files in a subfolder?
**A:** Yes, but they need to be in the project root to work correctly.

### Q: How do I know when setup is done?
**A:** You'll see "SETUP COMPLETE!" or "APPLICATION RUNNING" message

---

## 🚀 Summary for Your Team

**Tell them:**

1. **First time:**
   - Double-click `setup_environment.bat`
   - Follow instructions on screen
   - Edit `.env` with database password
   - Done!

2. **Every day:**
   - Double-click `run_app.bat`
   - Open: http://localhost:5000
   - Work!

3. **Problems?**
   - Check Troubleshooting section
   - Read error messages carefully
   - Check prerequisites installed

---

## 📌 Important Notes

- ⚠️ **Don't edit batch files** unless you know what you're doing
- ⚠️ **Keep .env file safe** - it has passwords
- ⚠️ **PostgreSQL must be running** - always
- ⚠️ **Python must be in PATH** - test with `python --version`

---

## ✨ Features of These Batch Files

✅ Easy for non-technical users  
✅ Automatic error checking  
✅ Clear status messages  
✅ Helpful error messages  
✅ No manual typing needed  
✅ Works on Windows 7+  
✅ Can be run by double-clicking  
✅ Professional error handling  

---

**Ready? Have your team:**
1. Download project
2. Double-click: `setup_environment.bat`
3. Follow instructions
4. Double-click: `run_app.bat`
5. Use at: `http://localhost:5000`

**Done! 🎉**
