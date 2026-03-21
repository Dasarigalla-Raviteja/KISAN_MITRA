# How to Find "Enable Email Confirmations" in Supabase

## Step-by-Step Guide

### 1. Go to Supabase Dashboard
- Visit: https://app.supabase.com
- Select your project

### 2. Navigate to Authentication Settings
- In the **left sidebar**, click **"Authentication"**
- Then click **"Settings"** (or look for a Settings/Configuration tab)

### 3. Look for "Email" Section
You should see a section called **"Email"** or **"Email Auth"** with these settings:

- ✅ **Enable email confirmations** ← This is what you need to turn OFF
- Email template settings
- SMTP settings
- Rate limiting settings

### 4. Disable Email Confirmations
- Find the toggle switch for **"Enable email confirmations"**
- **Turn it OFF** (switch should be grey/unchecked)
- The page should auto-save, or click **"Save"** if there's a button

### 5. Verify
- The toggle should now be OFF
- Try registering a new user in your app
- It should work without the rate limit error!

## What You're Looking For

The setting looks like this:
```
┌─────────────────────────────────────┐
│ Email                                │
├─────────────────────────────────────┤
│ ☐ Enable email confirmations        │  ← Turn this OFF
│                                      │
│ [Other email settings...]           │
└─────────────────────────────────────┘
```

## Alternative: Check "Providers" Tab

If you don't see it in Settings:
1. Go to **Authentication** → **Providers**
2. Click on **"Email"** provider
3. Look for **"Confirm email"** or **"Require email confirmation"**
4. Disable it there

## Still Can't Find It?

The exact location depends on your Supabase version:
- **Newer versions**: Authentication → Settings → Email section
- **Older versions**: Authentication → Configuration → Email Auth

Look for any setting related to "email confirmation" or "verify email" and disable it.
