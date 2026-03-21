# Quick Supabase Setup - Step by Step

## Step 1: Create New Supabase Project

1. Go to **https://supabase.com**
2. Click **"Start your project"** or **"New Project"**
3. Fill in:
   - **Project Name**: `kisanmitra` (or any name you like)
   - **Database Password**: Create a strong password (SAVE THIS!)
   - **Region**: Choose closest to you
4. Click **"Create new project"**
5. Wait 2-3 minutes for setup to complete

## Step 2: Get Your Credentials

Once project is ready:

1. Click the **⚙️ Settings icon** (bottom left)
2. Click **"API"** in the settings menu

### Copy these 3 values:

**1. Project URL:**
- Look for "Project URL"
- Copy it (looks like: `https://xxxxxxxxxxxxx.supabase.co`)

**2. anon public key:**
- Under "Project API keys"
- Find "anon" → "public" key
- Click the eye icon to reveal, then copy
- Starts with `eyJ...`

**3. service_role key:**
- Under "Project API keys"  
- Find "service_role" → "secret" key
- Click the eye icon to reveal, then copy
- Starts with `eyJ...`
- ⚠️ **KEEP THIS SECRET!**

**4. Database Connection String:**
- Still in Settings, click **"Database"**
- Scroll to "Connection string"
- Click **"URI"** tab
- Copy the connection string
- It looks like: `postgresql://postgres.[ref]:[YOUR-PASSWORD]@aws-0-[region].pooler.supabase.com:6543/postgres`
- **Replace `[YOUR-PASSWORD]`** with the password you created in Step 1
- **Add `?sslmode=require`** at the end

Example:
```
postgresql://postgres.xxxxx:MyPassword123@aws-0-us-east-1.pooler.supabase.com:6543/postgres?sslmode=require
```

## Step 3: Run SQL in Supabase SQL Editor

1. In Supabase dashboard, click **"SQL Editor"** (left sidebar)
2. Click **"New query"** button
3. Copy the ENTIRE SQL code from `supabase_tables.sql` file
4. Paste it into the SQL Editor
5. Click **"Run"** button (or press `Ctrl+Enter`)
6. You should see: **"Success. No rows returned"**

## Step 4: Verify Tables Created

1. Click **"Table Editor"** (left sidebar)
2. You should see these tables:
   - ✅ `users`
   - ✅ `diagnoses`
   - ✅ `user_activities`
   - ✅ `listings`
   - ✅ `advisory_records`

## Step 5: Update .env File

1. Open `.env` file in your project root
2. Update these lines with your new credentials:

```env
SUPABASE_URL=https://xxxxxxxxxxxxx.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
DATABASE_URL=postgresql://postgres.xxxxx:YourPassword@aws-0-us-east-1.pooler.supabase.com:6543/postgres?sslmode=require
```

**Replace:**
- `https://xxxxxxxxxxxxx.supabase.co` → Your Project URL
- `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...` → Your actual keys
- `postgresql://postgres.xxxxx:YourPassword@...` → Your database connection string

## Step 6: Test Connection

Run this command to test:

```powershell
cd D:\SIHINTERNAL\SIHS\SIHH
python test_supabase_connection.py
```

If successful, you'll see:
```
✅ Supabase Database Integration: WORKING
✅ Users are stored in Supabase database
```

## Step 7: Restart Servers

After updating .env, restart your servers:

1. **Backend**: Stop and restart `python backend\plant_diagnosis_api.py`
2. **Frontend**: Stop and restart `npm run dev`

---

## Quick Checklist

- [ ] Created Supabase project
- [ ] Copied Project URL
- [ ] Copied anon key
- [ ] Copied service_role key
- [ ] Copied database connection string (with password replaced)
- [ ] Ran SQL script in SQL Editor
- [ ] Verified 5 tables created
- [ ] Updated .env file with all 4 values
- [ ] Tested connection successfully
- [ ] Restarted servers

---

## Need Help?

If you get errors:
- **"Supabase configuration missing"** → Check .env file has all 4 variables
- **"Connection failed"** → Check DATABASE_URL has correct password and `?sslmode=require`
- **"Table does not exist"** → Run the SQL script again in SQL Editor
