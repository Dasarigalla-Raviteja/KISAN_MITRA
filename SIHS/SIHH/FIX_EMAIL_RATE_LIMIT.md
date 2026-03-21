# Fix: "Email Rate Limit Exceeded" Error

## ✅ Quick Fix (Do This First!)

### Option 1: Disable Email Confirmation in Supabase Dashboard (Recommended)

1. **Go to Supabase Dashboard**
   - Visit: https://app.supabase.com
   - Select your project

2. **Navigate to Authentication Settings**
   - Click **"Authentication"** in left sidebar
   - Click **"Settings"** tab

3. **Disable Email Confirmation**
   - Find **"Enable email confirmations"** toggle
   - **Turn it OFF** (disable)
   - Click **"Save"**

4. **Try Registering Again**
   - Go back to your app
   - Try signing up again
   - It should work now!

### Option 2: Wait for Rate Limit to Reset

- Supabase free tier allows ~3-4 emails per hour
- Wait 30-60 minutes
- Try again

## Why This Happens

Supabase sends confirmation emails when users register. The free tier has rate limits:
- **Free tier**: ~3-4 emails per hour
- **Pro tier**: Higher limits

Since your app converts phone numbers to email format (`1234567890@kisanmitra.local`), each registration attempt sends an email, quickly hitting the limit.

## Permanent Solution

For development/testing, **disable email confirmation** in Supabase. For production, you can:
1. Upgrade to Pro tier
2. Use custom SMTP (configure your own email service)
3. Implement phone/SMS authentication instead

## After Fixing

Once you disable email confirmation:
- Users can register immediately without email verification
- No more rate limit errors
- Perfect for development and testing

---

**Note**: I've also updated the code to handle this better. After disabling email confirmation in Supabase, registration should work immediately!
