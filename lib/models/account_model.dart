class AccountModel {
  final String id;
  final String userId;
  final String name;
  final double balance;
  final String currency;
  final String? icon;
  
  AccountModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.balance,
    required this.currency,
    this.icon,
  });
  
  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
      currency: json['currency'] as String,
      icon: json['icon'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'balance': balance,
      'currency': currency,
      'icon': icon,
    };
  }
}
