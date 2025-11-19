# 🚀 Quick Fix for Email Confirmation

## ⚡ Fastest Solution (2 minutes)

### Option 1: Disable Email Confirmation (Easiest for Testing)

1. Go to: https://supabase.com/dashboard
2. Select your project
3. Click **Settings** (⚙️) → **Authentication**
4. Scroll to **"Email Auth"** section
5. **Turn OFF** "Enable email confirmations"
6. Click **Save**

✅ **Done!** Now you can sign up and sign in immediately without email confirmation.

---

### Option 2: Fix Redirect URLs (For Production)

1. Go to: https://supabase.com/dashboard
2. Select your project  
3. Click **Settings** (⚙️) → **Authentication**
4. Scroll to **"Redirect URLs"** section
5. Click **"Add URL"** and add:
   ```
   pocketfinance://auth
   ```
6. Click **Save**

✅ **Done!** Email confirmation links will now work properly.

---

## 🔄 After Making Changes

1. **Restart your app**:
   ```bash
   # Stop the current app (press 'q' in terminal)
   # Then run again:
   flutter run -d emulator-5554
   ```

2. **Test sign up** with a new email

3. **Check email** - the confirmation link should work now

---

## ✅ What I Fixed in Your Code

1. ✅ Added deep linking support in AndroidManifest.xml
2. ✅ Configured Supabase to use `pocketfinance://auth` redirect
3. ✅ Updated sign-up to include redirect URL

Now you just need to configure Supabase dashboard (steps above)!

