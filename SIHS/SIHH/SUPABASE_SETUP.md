# Supabase Setup Guide for KisanMitra

This guide will help you set up a new Supabase project and configure it for the KisanMitra application.

## Step 1: Create a Supabase Account and Project

1. **Go to Supabase**: Visit [https://supabase.com](https://supabase.com)
2. **Sign Up/Login**: Create a free account or log in if you already have one
3. **Create New Project**:
   - Click "New Project"
   - Enter a project name (e.g., "kisanmitra")
   - Enter a database password (save this securely!)
   - Select a region closest to you
   - Click "Create new project"
   - Wait 2-3 minutes for the project to be set up

## Step 2: Get Your Supabase Credentials

Once your project is created:

1. **Go to Project Settings**:
   - Click the gear icon (⚙️) in the left sidebar
   - Select "API" from the settings menu

2. **Copy the following values**:
   - **Project URL**: Found under "Project URL" (looks like: `https://xxxxx.supabase.co`)
   - **anon/public key**: Found under "Project API keys" → "anon" → "public" (starts with `eyJ...`)
   - **service_role key**: Found under "Project API keys" → "service_role" → "secret" (starts with `eyJ...`)
     - ⚠️ **IMPORTANT**: Keep the service_role key secret! Never expose it in frontend code.

3. **Get Database Connection String**:
   - Still in Settings, go to "Database"
   - Scroll down to "Connection string"
   - Select "URI" tab
   - Copy the connection string (looks like: `postgresql://postgres:[YOUR-PASSWORD]@db.xxxxx.supabase.co:5432/postgres`)
   - Replace `[YOUR-PASSWORD]` with the database password you set when creating the project

## Step 3: Create Database Tables

1. **Go to SQL Editor**:
   - Click "SQL Editor" in the left sidebar
   - Click "New query"

2. **Run the SQL Script**:
   - Open the file `supabase_tables.sql` in this project
   - Copy all the SQL code from that file
   - Paste it into the Supabase SQL Editor
   - Click "Run" (or press Ctrl+Enter)
   - You should see "Success. No rows returned"

3. **Verify Tables Created**:
   - Go to "Table Editor" in the left sidebar
   - You should see these tables:
     - `users`
     - `diagnoses`
     - `user_activities`
     - `listings`
     - `advisory_records`

## Step 4: Configure Row Level Security (RLS)

The SQL script already includes RLS policies, but verify they're enabled:

1. **Go to Authentication** → **Policies** in the left sidebar
2. **Verify RLS is enabled** for all tables:
   - `users`
   - `diagnoses`
   - `user_activities`
   - `listings`
   - `advisory_records`

## Step 5: Set Up Environment Variables

1. **Create `.env` file** in the project root (`D:\SIHINTERNAL\SIHS\SIHH\.env`)

2. **Add the following variables**:

```env
# Supabase Configuration
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_ANON_KEY=your-anon-key-here
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key-here

# Database Connection (PostgreSQL)
DATABASE_URL=postgresql://postgres:your-password@db.your-project-id.supabase.co:5432/postgres?sslmode=require

# Optional: Other API Keys (if you have them)
GEMINI_API_KEY=your-gemini-api-key
OPENAI_API_KEY=your-openai-api-key
HF_TOKEN=your-huggingface-token
OPENWEATHERMAP_API_KEY=your-weather-api-key
VITE_OPENWEATHERMAP_API_KEY=your-weather-api-key
```

3. **Replace the placeholder values** with your actual credentials from Step 2

## Step 6: Test the Connection

Run the test script to verify everything is working:

```powershell
cd D:\SIHINTERNAL\SIHS\SIHH
python test_supabase_connection.py
```

You should see:
- ✅ Supabase Database Integration: WORKING
- ✅ Users are stored in Supabase database

## Step 7: Configure Authentication (Optional but Recommended)

1. **Go to Authentication** → **Providers** in Supabase dashboard
2. **Enable Email Provider** (usually enabled by default)
3. **Configure Email Templates** (optional):
   - Go to Authentication → Email Templates
   - Customize welcome emails, password reset, etc.

## Troubleshooting

### Issue: "Supabase configuration missing"
- **Solution**: Check that your `.env` file exists and contains all three Supabase variables

### Issue: "Failed to initialize Supabase clients"
- **Solution**: Verify your SUPABASE_URL and SUPABASE_ANON_KEY are correct

### Issue: "Database connection failed"
- **Solution**: 
  - Check your DATABASE_URL format
  - Ensure the password in DATABASE_URL matches your database password
  - Verify `?sslmode=require` is at the end of the connection string

### Issue: "Table does not exist"
- **Solution**: Run the SQL script from `supabase_tables.sql` in the Supabase SQL Editor

### Issue: "Permission denied" or RLS errors
- **Solution**: Check that RLS policies are created correctly in the SQL script

## Security Notes

1. **Never commit `.env` file** to version control
2. **Service Role Key** has admin access - keep it secret
3. **Anon Key** is safe for frontend use (it's restricted by RLS policies)
4. **Database Password** should be strong and unique

## Next Steps

After setting up Supabase:
1. Restart your backend server: `python backend\plant_diagnosis_api.py`
2. Restart your frontend server: `npm run dev`
3. Test user registration and login functionality

## Quick Reference

- **Supabase Dashboard**: https://app.supabase.com
- **Project Settings**: Gear icon → API / Database
- **SQL Editor**: Left sidebar → SQL Editor
- **Table Editor**: Left sidebar → Table Editor
- **Authentication**: Left sidebar → Authentication
