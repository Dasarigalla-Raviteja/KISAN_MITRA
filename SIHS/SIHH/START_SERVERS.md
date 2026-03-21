# How to Start the Project - FIXED

## ✅ Issues Fixed:
1. ✅ Fixed Unicode encoding errors (removed emojis from print statements)
2. ✅ Supabase configuration verified
3. ✅ Default location set to Chennai, Tamil Nadu

## 🚀 Starting the Servers

### Step 1: Start Backend Server

**Open a NEW PowerShell/Terminal window:**

```powershell
cd D:\SIHINTERNAL\SIHS\SIHH
python backend\plant_diagnosis_api.py
```

**You should see:**
```
[INFO] Starting development server on port 8000
 * Running on http://0.0.0.0:8000
```

**Keep this window open!**

### Step 2: Start Frontend Server

**Open ANOTHER PowerShell/Terminal window:**

```powershell
cd D:\SIHINTERNAL\SIHS\SIHH
npm run dev
```

**You should see:**
```
  VITE v5.x.x  ready in xxx ms

  ➜  Local:   http://localhost:5000/
  ➜  Network: http://192.168.x.x:5000/
```

**Keep this window open too!**

### Step 3: Access the App

Open your browser and go to:
```
http://localhost:5000
```

## ✅ Verify Everything is Working

1. **Backend running?** Check: http://localhost:8000/api/health
   - Should return a JSON response

2. **Frontend running?** Check: http://localhost:5000
   - Should show the app

3. **Signup working?**
   - Go to signup page
   - Fill in the form (location should be pre-filled: Chennai, Tamil Nadu)
   - Click Register
   - Should work now!

## 🔧 Troubleshooting

### Backend won't start?
- Check if port 8000 is already in use: `netstat -ano | findstr ":8000"`
- Kill any process using port 8000
- Make sure Python dependencies are installed: `pip install -r requirements.txt`

### Frontend won't start?
- Check if port 5000 is already in use
- Make sure Node modules are installed: `npm install`

### Signup still failing?
1. Check backend terminal for error messages
2. Check browser console (F12) for errors
3. Verify Supabase credentials in `.env` file
4. Make sure email confirmation is disabled in Supabase dashboard

## 📝 Important Notes

- **Keep both terminal windows open** while using the app
- Backend must be running for signup/login to work
- Frontend must be running to see the app
- If you see "Network error", the backend is not running
