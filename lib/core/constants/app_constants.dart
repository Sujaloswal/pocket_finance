class AppConstants {
  static const String appName = 'Pocket Finance';
  
  // Transaction Types
  static const String income = 'income';
  static const String expense = 'expense';
  
  // Categories
  static const List<String> expenseCategories = [
    'Food & Dining',
    'Shopping',
    'Transportation',
    'Bills & Utilities',
    'Entertainment',
    'Healthcare',
    'Education',
    'Other',
  ];
  
  static const List<String> incomeCategories = [
    'Salary',
    'Freelance',
    'Investment',
    'Gift',
    'Other',
  ];
  
  // Currency
  static const String defaultCurrency = 'USD';
}
