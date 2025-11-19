class BudgetModel {
  final String id;
  final String userId;
  final String category;
  final double limit;
  final double spent;
  final DateTime startDate;
  final DateTime endDate;
  
  BudgetModel({
    required this.id,
    required this.userId,
    required this.category,
    required this.limit,
    required this.spent,
    required this.startDate,
    required this.endDate,
  });
  
  double get percentage => (spent / limit * 100).clamp(0, 100);
  bool get isExceeded => spent > limit;
  
  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      category: json['category'] as String,
      limit: (json['budget_limit'] as num).toDouble(),
      spent: (json['spent'] as num).toDouble(),
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'category': category,
      'budget_limit': limit,
      'spent': spent,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
    };
  }
}
