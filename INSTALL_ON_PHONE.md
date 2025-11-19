# 📱 Install App on Your Phone - Quick Guide

## ⚠️ Current Issue: Low Disk Space

Your computer doesn't have enough disk space to build the app. You need to free up space first.

## 🔧 Step 1: Free Up Disk Space (Required)

### Quick Ways to Free Space:

1. **Delete Temporary Files:**
   - Press `Win + R`, type `%temp%`, press Enter
   - Delete all files (skip files in use)
   - Empty Recycle Bin

2. **Clear Gradle Cache (Already done, but you can do more):**
   - Delete: `C:\Users\sujal\.gradle\caches` (if it exists)
   - This can free 1-5 GB

3. **Clear Flutter Cache:**
   - Run: `flutter clean` (already done)
   - Delete: `C:\Users\sujal\.pub-cache` (optional, will re-download packages)

4. **Delete Old Android SDK Files:**
   - Go to: `C:\Users\sujal\AppData\Local\Android\Sdk`
   - Delete old emulator images you don't use
   - Delete old build tools

5. **Use Disk Cleanup:**
   - Search "Disk Cleanup" in Windows
   - Select C: drive
   - Clean system files
   - This can free 5-10 GB

**Target: Free up at least 5-10 GB of space**

---

## 📲 Step 2: Build and Install APK

Once you have free space, run these commands:

```bash
cd d:\pocket_finance
flutter build apk --release -t lib/main_demo.dart --split-per-abi
```

This will create APK files in: `build\app\outputs\flutter-apk\`

---

## 📥 Step 3: Install APK on Your Phone

### Method 1: Using ADB (Automatic)
```bash
flutter install -d 10BD6715J3000CS
```

### Method 2: Manual Transfer
1. Find the APK: `build\app\outputs\flutter-apk\app-arm64-v8a-release.apk`
2. Copy it to your phone (via USB, email, or cloud)
3. On your phone:
   - Open File Manager
   - Find the APK file
   - Tap it to install
   - Allow "Install from unknown sources" if prompted
   - Install

---

## ✅ Alternative: Use Existing APK

If you have the APK files we built earlier, you can install them directly:

1. Find the APK file (should be around 15-20 MB)
2. Transfer to your phone
3. Install manually

---

## 🎯 Quick Fix Summary

1. **Free up 5-10 GB disk space** (most important!)
2. Run: `flutter build apk --release -t lib/main_demo.dart --split-per-abi`
3. Install: `flutter install -d 10BD6715J3000CS` OR transfer APK manually

---

**Once you free up space, let me know and I'll help you build and install!**

