# 🚀 Quick Start Guide

Get your Pocket Finance app running in 10 minutes!

## Step 1: Install Dependencies (1 minute)

```bash
flutter pub get
```

## Step 2: Setup Supabase (5 minutes)

### Create Project
1. Go to [supabase.com](https://supabase.com)
2. Sign up / Log in
3. Click "New Project"
4. Name: `pocket-finance`
5. Create strong password
6. Choose region
7. Wait ~2 minutes for setup

### Get API Keys
1. Go to **Settings** → **API**
2. Copy:
   - **Project URL**
   - **anon public** key

### Create Database
1. Go to **SQL Editor**
2. Click **New Query**
3. Copy entire content from `supabase_schema.sql`
4. Click **Run**
5. Should see "Success"

## Step 3: Configure App (2 minutes)

### Edit .env file
```env
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
EXCHANGE_RATE_API_KEY=optional
```

## Step 4: Run App (2 minutes)

```bash
# Check for errors
flutter analyze

# Run on device/emulator
flutter run
```

## Step 5: Test (2 minutes)

1. **Sign Up**: Create account with any email
2. **Add Transaction**:
   - Tap + button
   - Type: Expense
   - Amount: 50
   - Category: Food & Dining
   - Save
3. **View Analytics**: Check pie chart
4. **Currency Converter**: Profile → Currency Converter

## ✅ Success Checklist

- [ ] App launches without errors
- [ ] Can create account
- [ ] Can add transaction
- [ ] Transaction appears in list
- [ ] Analytics shows pie chart
- [ ] Currency converter works
- [ ] Can sign out and sign in again

## 🐛 Troubleshooting

### "Invalid API key"
→ Check `.env` file, restart app

### "Row Level Security" error
→ Run SQL script again in Supabase

### Build errors
→ Run `flutter clean && flutter pub get`

### Transactions not showing
→ Check you're logged in, verify Supabase dashboard

## 📱 What's Next?

- Add more transactions
- Explore analytics
- Try currency converter
- Check out the code structure
- Read FEATURES.md for details

## 🎯 For Demo

See `DEPLOYMENT_CHECKLIST.md` for presentation tips!

---

**Need help?** Check README.md or SETUP_GUIDE.md for detailed instructions.
