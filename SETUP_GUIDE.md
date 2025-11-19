# Quick Setup Guide for Internship Demo

## Step 1: Supabase Setup (5 minutes)

1. Go to [supabase.com](https://supabase.com) and create a free account
2. Click "New Project"
3. Fill in:
   - Name: `pocket-finance`
   - Database Password: (create a strong password)
   - Region: Choose closest to you
4. Wait for project to initialize (~2 minutes)

## Step 2: Get API Keys

1. In your Supabase project, go to **Settings** > **API**
2. Copy these two values:
   - **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - **anon public** key (long string starting with `eyJ...`)

## Step 3: Create Database Tables

1. In Supabase, go to **SQL Editor**
2. Click **New Query**
3. Copy and paste the SQL from README.md (section 4)
4. Click **Run** or press `Ctrl+Enter`
5. You should see "Success. No rows returned"

## Step 4: Configure Your App

1. Open the project in your code editor
2. Find the `.env` file in the root directory
3. Replace the placeholder values:

```env
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
EXCHANGE_RATE_API_KEY=optional
```

## Step 5: Run the App

```bash
# Install dependencies
flutter pub get

# Run on your device/emulator
flutter run
```

## Step 6: Test the App

1. **Sign Up**: Create a test account (use any email format)
2. **Add Transaction**: Tap the + button
   - Select "Expense"
   - Amount: 50
   - Category: Food & Dining
   - Description: Lunch
   - Save
3. **View Analytics**: Check the Analytics tab
4. **Currency Converter**: Go to Profile > Currency Converter

## Troubleshooting

### "Invalid API key" error
- Double-check your `.env` file has correct values
- Make sure there are no extra spaces
- Restart the app after changing `.env`

### "Row Level Security" error
- Make sure you ran ALL the SQL commands
- Check that policies were created successfully

### Transactions not showing
- Verify you're logged in with the same account
- Check Supabase dashboard > Table Editor > transactions
- Make sure RLS policies are enabled

## Demo Tips for Internship

1. **Show the code structure**: Explain the clean architecture
2. **Highlight features**:
   - State management with Riverpod
   - REST API integration (currency converter)
   - Supabase backend
   - Material Design 3 UI
3. **Explain decisions**: Why you chose each technology
4. **Show database**: Open Supabase dashboard during demo
5. **Discuss scalability**: How you'd add more features

## Key Points to Mention

- ✅ Clean architecture with separation of concerns
- ✅ Real backend integration (not just local storage)
- ✅ REST API consumption
- ✅ Modern state management
- ✅ Responsive UI with Material Design 3
- ✅ Security with Row Level Security
- ✅ Production-ready code structure

Good luck with your internship! 🚀
