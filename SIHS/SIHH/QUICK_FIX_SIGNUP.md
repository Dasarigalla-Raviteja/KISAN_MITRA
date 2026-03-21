# Quick Fix: Signup Network Error

## Problem
"Network error during registration" means the **backend server is not running**.

## Solution

### Start Backend Server (REQUIRED)

**Open a NEW PowerShell/Terminal window and run:**

```powershell
cd D:\SIHINTERNAL\SIHS\SIHH
python backend\plant_diagnosis_api.py
```

**You should see:**
```
[INFO] Starting development server on port 8000
 * Running on http://0.0.0.0:8000
```

**Keep this terminal window open!**

### Verify Backend is Running

Check if backend is accessible:
- Open browser: http://localhost:8000/api/health
- Should return JSON with "database": "connected"

### Then Try Signup Again

1. Go to http://localhost:5000
2. Click Signup
3. Fill the form
4. Click Register

## Important Notes

- **Backend MUST be running** for signup to work
- Frontend (port 5000) is already running
- Backend (port 8000) needs to be started manually
- Keep the backend terminal window open while using the app

## If Backend Won't Start

1. Check for errors in the terminal
2. Make sure Python dependencies are installed: `pip install -r requirements.txt`
3. Check if port 8000 is already in use: `netstat -ano | findstr ":8000"`
