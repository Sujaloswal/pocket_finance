# 🔧 Fix Email Confirmation Issue - Step by Step Guide

## Problem
Email confirmation links are going to `localhost:60904` instead of your app.

## ✅ Solution: Configure Supabase Redirect URLs

### Step 1: Go to Supabase Dashboard
1. Open https://supabase.com/dashboard
2. Select your project: **pocket-finance** (or your project name)
3. Click **Settings** (⚙️ gear icon at bottom left)
4. Click **Authentication** in the settings menu

### Step 2: Configure Redirect URLs
1. Scroll down to **"Redirect URLs"** section
2. You'll see a list of allowed redirect URLs
3. Click **"Add URL"** button
4. Add these URLs (one at a time):

   ```
   pocketfinance://auth
   ```

   ```
   https://igpegnbxqnhzcfmqq.supabase.co/auth/v1/callback
   ```

   ```
   com.example.pocket_finance://auth
   ```

5. Click **"Save"** after adding each URL

### Step 3: Disable Email Confirmation (For Testing - Optional)
If you want to skip email confirmation for easier testing:

1. In **Authentication** settings, scroll to **"Email Auth"** section
2. Find **"Enable email confirmations"** toggle
3. **Turn it OFF** (disable email confirmation)
4. Click **"Save"**

⚠️ **Note**: For production, you should keep email confirmation enabled for security.

### Step 4: Test the Fix
1. Restart your app (stop and run again)
2. Try signing up with a new email
3. Check your email - the confirmation link should now work properly
4. Click the link - it should open your app and confirm your account

## Alternative: Use Magic Link (No Password)
If email confirmation is still problematic, you can use magic links:

1. In Supabase Dashboard → **Authentication** → **Email Auth**
2. Enable **"Enable magic links"**
3. Users will receive a link to sign in without password

## 🔍 Verify It's Working
After configuring:
- Sign up with a test email
- Check the confirmation email
- The link should start with `pocketfinance://auth` or your Supabase URL
- Clicking it should open your app (not localhost)

## 🐛 Still Having Issues?
1. **Clear app data**: Uninstall and reinstall the app
2. **Check Supabase logs**: Dashboard → Logs → Auth Logs
3. **Verify .env file**: Make sure SUPABASE_URL is correct
4. **Restart the app**: Stop and run `flutter run` again

---

**Quick Fix**: If you just want to test without email confirmation, disable it in Supabase Dashboard → Authentication → Email Auth → Disable "Enable email confirmations"

