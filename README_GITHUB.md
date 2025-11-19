# 💰 Pocket Finance

A professional personal finance management app built with Flutter and Supabase.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Supabase](https://img.shields.io/badge/Supabase-Backend-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## ✨ Features

- 🔐 **Secure Authentication** - Email/password login with Supabase
- 💸 **Transaction Tracking** - Track income and expenses with categories
- 📊 **Visual Analytics** - Beautiful pie charts showing spending patterns
- 💱 **Currency Converter** - Real-time exchange rates via REST API
- ☁️ **Cloud Sync** - Data synced across all devices
- 🎨 **Modern UI** - Material Design 3 with light/dark themes
- 📱 **Cross-Platform** - Works on Android, iOS, and Web

## 📸 Screenshots

[Add your screenshots here]

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Dart SDK 3.0+
- Supabase account (free tier works!)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/pocket_finance_supabase.git
cd pocket_finance_supabase
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Set up Supabase**
   - Create a project at [supabase.com](https://supabase.com)
   - Run the SQL from `supabase_schema.sql` in SQL Editor
   - Get your Project URL and anon key

4. **Configure environment**
   - Copy `.env.example` to `.env`
   - Add your Supabase credentials:
```env
SUPABASE_URL=your_project_url
SUPABASE_ANON_KEY=your_anon_key
```

5. **Run the app**
```bash
flutter run
```

## 📦 Build APK

```bash
# Release APK
flutter build apk --release

# Split APKs (smaller size)
flutter build apk --split-per-abi
```

APK location: `build/app/outputs/flutter-apk/`

## 🏗️ Tech Stack

- **Frontend**: Flutter 3.0+
- **Backend**: Supabase (PostgreSQL + Auth)
- **State Management**: Riverpod
- **Charts**: FL Chart
- **HTTP**: http package
- **API**: ExchangeRate-API

## 📁 Project Structure

```
lib/
├── app.dart                    # Main app widget
├── main.dart                   # Entry point
├── core/
│   ├── constants/              # App constants
│   └── theme/                  # Theme configuration
├── models/                     # Data models
├── providers/                  # Riverpod providers
├── services/                   # Business logic & API
└── screens/                    # UI screens
    ├── auth/                   # Login/Signup
    ├── home/                   # Home navigation
    ├── transactions/           # Transaction management
    ├── analytics/              # Charts & insights
    └── profile/                # User profile
```

## 🔑 Key Features Explained

### Authentication
- Secure email/password authentication
- Session management
- Auto-login on app restart

### Transaction Management
- Add income/expense transactions
- 8 expense categories, 5 income categories
- Date selection and descriptions
- Real-time balance calculation

### Analytics
- Pie chart visualization
- Category-wise breakdown
- Spending percentages

### Currency Converter
- Real-time exchange rates
- 9 major currencies supported
- Free API (no key required)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

[Your Name]
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Supabase for the excellent backend platform
- ExchangeRate-API for free currency data
- FL Chart for beautiful visualizations

## 📞 Support

If you have any questions or issues, please open an issue on GitHub.

---

**⭐ If you like this project, please give it a star!**
