# Pocket Finance - Feature Documentation

## 🎯 Core Features

### 1. Authentication System
**Technology**: Supabase Auth

**Features**:
- Email/password registration
- Secure login with validation
- Automatic session management
- Password requirements (min 6 characters)
- Email verification support

**Files**:
- `lib/services/supabase_service.dart` - Auth service
- `lib/providers/auth_provider.dart` - State management
- `lib/screens/auth/login_screen.dart` - Login UI
- `lib/screens/auth/signup_screen.dart` - Registration UI

---

### 2. Transaction Management
**Technology**: Supabase Database + Riverpod

**Features**:
- Add income/expense transactions
- Categorize transactions (8 expense, 5 income categories)
- Add descriptions and dates
- Real-time balance calculation
- Delete transactions
- View transaction history

**Categories**:
- **Expense**: Food & Dining, Shopping, Transportation, Bills & Utilities, Entertainment, Healthcare, Education, Other
- **Income**: Salary, Freelance, Investment, Gift, Other

**Files**:
- `lib/models/transaction_model.dart` - Data model
- `lib/services/transaction_service.dart` - CRUD operations
- `lib/providers/transaction_provider.dart` - State management
- `lib/screens/transactions/transactions_screen.dart` - List view
- `lib/screens/transactions/add_transaction_screen.dart` - Add/Edit form

---

### 3. Visual Analytics
**Technology**: FL Chart Library

**Features**:
- Pie chart showing expense distribution
- Category-wise spending breakdown
- Percentage calculations
- Top 5 spending categories highlighted
- Color-coded categories

**Insights Provided**:
- Total spending per category
- Percentage of total expenses
- Visual comparison between categories

**Files**:
- `lib/screens/analytics/analytics_screen.dart`

---

### 4. Currency Converter
**Technology**: ExchangeRate-API (REST API)

**Features**:
- Real-time exchange rates
- Support for 9 major currencies (USD, EUR, GBP, JPY, AUD, CAD, CHF, CNY, INR)
- Instant conversion
- No API key required (free tier)

**API Endpoint**: `https://api.exchangerate-api.com/v4/latest/{currency}`

**Files**:
- `lib/services/exchange_rate_service.dart` - API integration
- `lib/screens/profile/profile_screen.dart` - UI implementation

---

### 5. Modern UI/UX
**Technology**: Material Design 3

**Features**:
- Light and dark theme support
- Responsive layouts
- Smooth animations
- Bottom navigation
- Card-based design
- Custom color scheme
- Icon-based navigation

**Design Elements**:
- Primary Color: #6C63FF (Purple)
- Secondary Color: #00D4AA (Teal)
- Success: #51CF66 (Green)
- Error: #FF6B6B (Red)

**Files**:
- `lib/core/theme/app_theme.dart`

---

## 🏗️ Architecture

### State Management
**Pattern**: Riverpod (Provider Pattern)

**Providers**:
- `authStateProvider` - Authentication state stream
- `currentUserProvider` - Current user data
- `authNotifierProvider` - Auth actions (login, signup, logout)
- `transactionNotifierProvider` - Transaction CRUD operations

### Data Flow
```
UI Screen → Provider → Service → Supabase → Database
                ↓
            State Update
                ↓
            UI Rebuild
```

---

## 🔐 Security Features

### Row Level Security (RLS)
- Users can only access their own data
- Automatic user_id filtering
- Secure by default

### Authentication
- Secure token storage
- Automatic session refresh
- Password hashing (handled by Supabase)

---

## 📊 Database Schema

### Transactions Table
```sql
- id: UUID (Primary Key)
- user_id: UUID (Foreign Key to auth.users)
- type: TEXT ('income' or 'expense')
- amount: DECIMAL(10, 2)
- category: TEXT
- description: TEXT (optional)
- date: TIMESTAMP
- account_id: UUID (optional, for future use)
- created_at: TIMESTAMP
```

### Accounts Table (Future Enhancement)
```sql
- id: UUID (Primary Key)
- user_id: UUID (Foreign Key)
- name: TEXT
- balance: DECIMAL(10, 2)
- currency: TEXT
- icon: TEXT (optional)
- created_at: TIMESTAMP
```

### Budgets Table (Future Enhancement)
```sql
- id: UUID (Primary Key)
- user_id: UUID (Foreign Key)
- category: TEXT
- limit: DECIMAL(10, 2)
- spent: DECIMAL(10, 2)
- start_date: TIMESTAMP
- end_date: TIMESTAMP
- created_at: TIMESTAMP
```

---

## 🚀 Performance Optimizations

1. **Indexed Queries**: Database indexes on user_id and date
2. **Lazy Loading**: Transactions loaded on demand
3. **Caching**: Riverpod caches provider data
4. **Efficient Rebuilds**: Only affected widgets rebuild
5. **Optimized Charts**: FL Chart uses canvas rendering

---

## 🎨 UI Components

### Screens
1. **Splash Screen** - Auth state checker
2. **Login Screen** - Email/password login
3. **Sign Up Screen** - New user registration
4. **Home Screen** - Bottom navigation container
5. **Transactions Screen** - Transaction list with summary
6. **Add Transaction Screen** - Form to add transactions
7. **Analytics Screen** - Pie chart and category breakdown
8. **Profile Screen** - User info and settings

### Reusable Components
- Custom cards with elevation
- Segmented buttons for type selection
- Date picker integration
- Dropdown menus for categories
- Loading indicators
- Error handling

---

## 📱 User Flow

```
1. App Launch
   ↓
2. Check Auth State
   ↓
3a. Not Logged In → Login Screen
   ↓
4a. Sign Up / Sign In
   ↓
5. Home Screen (Transactions Tab)
   ↓
6. Add Transaction (+)
   ↓
7. View Analytics
   ↓
8. Use Currency Converter
   ↓
9. Sign Out
```

---

## 🔄 API Integration

### Supabase APIs Used
- `auth.signUp()` - User registration
- `auth.signInWithPassword()` - User login
- `auth.signOut()` - User logout
- `from('transactions').select()` - Fetch transactions
- `from('transactions').insert()` - Add transaction
- `from('transactions').update()` - Update transaction
- `from('transactions').delete()` - Delete transaction

### External REST API
- **ExchangeRate-API**: Free currency conversion
- **Endpoint**: GET `https://api.exchangerate-api.com/v4/latest/{base}`
- **Response**: JSON with exchange rates
- **No Auth Required**: Free tier available

---

## 🎓 Learning Outcomes

This project demonstrates:
- ✅ Flutter app development
- ✅ State management with Riverpod
- ✅ Backend integration (Supabase)
- ✅ REST API consumption
- ✅ Database design and RLS
- ✅ Authentication flows
- ✅ Data visualization
- ✅ Material Design 3
- ✅ Clean architecture
- ✅ Error handling
- ✅ Form validation
- ✅ Async programming

---

## 🔮 Future Enhancements

### Phase 1 (Easy)
- [ ] Edit transactions
- [ ] Filter by date range
- [ ] Search transactions
- [ ] Export to CSV

### Phase 2 (Medium)
- [ ] Budget tracking with alerts
- [ ] Recurring transactions
- [ ] Multiple accounts
- [ ] Categories customization
- [ ] Dark mode toggle

### Phase 3 (Advanced)
- [ ] Receipt photo upload
- [ ] OCR for receipt scanning
- [ ] Expense sharing with friends
- [ ] Push notifications
- [ ] Biometric authentication
- [ ] Offline mode with sync
- [ ] Multi-currency accounts
- [ ] Investment tracking

---

## 📚 Dependencies Explained

```yaml
flutter_riverpod: ^2.4.9      # State management
supabase_flutter: ^2.0.0      # Backend & Auth
http: ^1.1.0                  # REST API calls
fl_chart: ^0.65.0             # Charts & graphs
flutter_slidable: ^3.0.1      # Swipe actions (future)
shimmer: ^3.0.0               # Loading animations (future)
intl: ^0.18.1                 # Date formatting
uuid: ^4.2.2                  # Unique ID generation
flutter_dotenv: ^5.1.0        # Environment variables
shared_preferences: ^2.2.2    # Local storage (future)
```

---

**Built for internship demonstration - showcasing real-world Flutter development skills!**
