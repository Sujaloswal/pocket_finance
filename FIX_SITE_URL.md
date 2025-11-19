# 🔧 Fix Supabase Site URL - Step by Step

## Problem
Your Supabase Site URL is set to `http://localhost:3000`, which causes email confirmation links to go to localhost instead of your app.

## ✅ Solution: Update Site URL in Supabase

### Step 1: Go to Supabase Dashboard
1. Open https://supabase.com/dashboard
2. Select your project
3. Click **Settings** (⚙️ gear icon at bottom left)
4. Click **Authentication** in the settings menu

### Step 2: Update Site URL
1. Scroll to the **"URL Configuration"** section at the top
2. Find **"Site URL"** field
3. **Change it from** `http://localhost:3000` **to**:
   ```
   pocketfinance://auth
   ```
4. Click **"Save"** button

### Step 3: Add Redirect URLs
1. Scroll down to **"Redirect URLs"** section
2. Click **"Add URL"** button
3. Add these URLs one by one (click Save after each):

   **URL 1:**
   ```
   pocketfinance://auth
   ```

   **URL 2:**
   ```
   com.example.pocket_finance://auth
   ```

   **URL 3:**
   ```
   https://igpegnbxqnhzcyzcfmqq.supabase.co/auth/v1/callback
   ```

4. Make sure all three URLs are in the list
5. Click **"Save"** after adding each URL

### Step 4: Disable Email Confirmation (For Testing - Recommended)
To make testing easier:

1. In the same **Authentication** settings page
2. Scroll to **"Email Auth"** section
3. Find **"Enable email confirmations"** toggle
4. **Turn it OFF** (disable email confirmation)
5. Click **"Save"**

✅ **Now you can sign up and sign in immediately without email confirmation!**

---

## 🔄 After Making Changes

1. **Restart your app**:
   - Stop the current app (press 'q' in terminal if it's running)
   - Run: `flutter run -d emulator-5554`

2. **Test sign up** with a new email

3. **You should be able to sign in immediately** (if email confirmation is disabled)

---

## 📋 Summary of Changes Needed

In Supabase Dashboard → Settings → Authentication:

1. ✅ **Site URL**: Change to `pocketfinance://auth`
2. ✅ **Redirect URLs**: Add `pocketfinance://auth`
3. ✅ **Email Confirmations**: Turn OFF (for testing)

---

## 🎯 What This Fixes

- ✅ Email confirmation links will use the correct URL
- ✅ Deep linking will work properly
- ✅ Sign up and sign in will work without email confirmation (if disabled)
- ✅ App will handle authentication redirects correctly

---

**After making these changes, restart your app and try signing up again!**

