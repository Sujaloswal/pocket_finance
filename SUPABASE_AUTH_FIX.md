# Fix Supabase Authentication

## The Issue
You're getting a 400 error when trying to sign in/sign up.

## Quick Fix

Go to your Supabase Dashboard:

1. Click **Authentication** (left sidebar)
2. Click **Providers** 
3. Find **Email** provider
4. Make sure these are enabled:
   - ✅ **Enable Email provider**
   - ✅ **Confirm email** (turn this OFF for testing)
5. Click **Save**

## Alternative: Disable Email Confirmation

1. Go to **Authentication** → **Settings**
2. Find **Email Auth**
3. Turn OFF **"Enable email confirmations"**
4. Save

This will let you sign up without email verification.

## Test Again

After making these changes:
1. Refresh your app
2. Try signing up with a new email
3. Should work now!
