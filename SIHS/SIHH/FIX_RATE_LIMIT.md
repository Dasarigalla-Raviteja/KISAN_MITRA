# Fix: "Email Rate Limit Exceeded" Error

## Problem
Supabase has rate limits on email sending. When you register too many users quickly, you hit this limit.

## Solution 1: Disable Email Confirmation (Recommended for Development)

1. **Go to Supabase Dashboard**
   - Open your project: https://app.supabase.com
   - Click on your project

2. **Navigate to Authentication Settings**
   - Click **"Authentication"** in the left sidebar
   - Click **"Settings"** (gear icon or Settings tab)

3. **Disable Email Confirmation**
   - Find **"Enable email confirmations"** toggle
   - **Turn it OFF** (disable it)
   - This will allow users to register without email confirmation

4. **Save Changes**
   - Click **"Save"** or the changes auto-save

## Solution 2: Wait and Retry

- Supabase rate limits reset after some time (usually 1 hour)
- Wait 30-60 minutes and try again
- The limit is typically around 3-4 emails per hour per project on free tier

## Solution 3: Use Phone Authentication Instead

If you want to use phone-based auth without email:
- Supabase supports phone/SMS authentication
- Requires Twilio or similar SMS provider setup
- More complex but avoids email rate limits

## Solution 4: Modify Signup to Skip Email

For development, you can modify the registration to use phone-only auth or skip Supabase email entirely.

## Quick Fix (Immediate)

**Disable email confirmation in Supabase:**
1. Supabase Dashboard → Your Project
2. Authentication → Settings
3. Turn OFF "Enable email confirmations"
4. Save
5. Try registering again

This will immediately fix the rate limit issue for development/testing.
