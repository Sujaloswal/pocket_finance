# Production Setup Guide - Build Mobile App

## 🎯 Goal
Build a production-ready APK that can be installed on Android phones.

## Step 1: Supabase Setup (5 minutes)

### Create Supabase Project
1. Go to https://supabase.com
2. Click "Start your project" → Sign up with GitHub/Google
3. Click "New Project"
4. Fill in:
   - **Name**: pocket-finance
   - **Database Password**: Create a strong password (SAVE THIS!)
   - **Region**: Choose closest to you
   - **Pricing Plan**: Free
5. Click "Create new project"
6. Wait 2-3 minutes for setup

### Get Your API Keys
1. In Supabase dashboard, go to **Settings** (gear icon) → **API**
2. You'll see:
   - **Project URL**: `https://xxxxx.supabase.co`
   - **Project API keys** → **anon public**: Long string starting with `eyJ...`
3. Copy both values

### Create Database Tables
1. In Supabase, click **SQL Editor** (left sidebar)
2. Click **New Query**
3. Open the file `supabase_schema.sql` in your project
4. Copy ALL the SQL code
5. Paste into Supabase SQL Editor
6. Click **Run** (or press Ctrl+Enter)
7. Should see "Success. No rows returned"

## Step 2: Configure Your App (1 minute)

Edit the `.env` file in your project root:

```env
SUPABASE_URL=https://your-project-ref.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
EXCHANGE_RATE_API_KEY=optional
```

Replace with YOUR actual values from Supabase!

## Step 3: Test the App (2 minutes)

```bash
# Run on Chrome to test
flutter run -d chrome

# Or run on Android emulator if you have one
flutter run
```

## Step 4: Build Android APK (3 minutes)

### Build Release APK
```bash
flutter build apk --release
```

The APK will be at:
```
build/app/outputs/flutter-apk/app-release.apk
```

### Build Split APKs (Smaller size - Recommended)
```bash
flutter build apk --split-per-abi
```

This creates 3 APKs (one for each architecture):
```
build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk  (32-bit ARM)
build/app/outputs/flutter-apk/app-arm64-v8a-release.apk    (64-bit ARM - Most phones)
build/app/outputs/flutter-apk/app-x86_64-release.apk       (Intel)
```

**Use `app-arm64-v8a-release.apk` for most modern phones!**

## Step 5: Install on Phone

### Method 1: USB Cable
1. Enable Developer Options on phone
2. Enable USB Debugging
3. Connect phone to computer
4. Run: `flutter install`

### Method 2: Transfer APK
1. Copy APK to phone (via USB, email, cloud)
2. Open APK on phone
3. Allow "Install from unknown sources"
4. Install

## Step 6: Test on Phone

1. Open the app
2. Sign up with email/password
3. Add transactions
4. Check analytics
5. Try currency converter

## 🎉 You're Done!

Your app is now:
- ✅ Production-ready
- ✅ Installable on Android
- ✅ Connected to cloud backend
- ✅ Real-time data sync
- ✅ Secure authentication

## 📱 App Size
- Full APK: ~25-30 MB
- Split APK: ~15-20 MB each

## 🚀 Next Steps

### Share Your App
- Send APK to friends
- Upload to Google Drive
- Share via WhatsApp/Telegram

### Publish to Play Store (Optional)
1. Create Google Play Developer account ($25 one-time)
2. Build App Bundle: `flutter build appbundle`
3. Upload to Play Console
4. Fill in store listing
5. Submit for review

### Add More Features
- Budget tracking
- Recurring transactions
- Export to PDF
- Dark mode toggle
- Biometric login

## 🔧 Troubleshooting

### "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk
```

### "SDK version error"
Edit `android/app/build.gradle`:
```gradle
minSdkVersion 21
targetSdkVersion 34
```

### "Supabase connection error"
- Check `.env` file has correct values
- Verify internet connection
- Check Supabase project is active

## 📞 Support

If you face issues:
1. Check error message
2. Run `flutter doctor`
3. Check Supabase dashboard
4. Verify `.env` configuration
