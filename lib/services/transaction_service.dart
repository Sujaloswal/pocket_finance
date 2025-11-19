import 'package:uuid/uuid.dart';
import '../models/transaction_model.dart';
import 'supabase_service.dart';

class TransactionService {
  static const _uuid = Uuid();
  
  static Future<List<TransactionModel>> getTransactions() async {
    final response = await SupabaseService.client
        .from('transactions')
        .select()
        .eq('user_id', SupabaseService.userId!)
        .order('date', ascending: false);
    
    return (response as List).map((e) => TransactionModel.fromJson(e)).toList();
  }
  
  static Future<void> addTransaction(TransactionModel transaction) async {
    await SupabaseService.client.from('transactions').insert(transaction.toJson());
  }
  
  static Future<void> updateTransaction(TransactionModel transaction) async {
    await SupabaseService.client
        .from('transactions')
        .update(transaction.toJson())
        .eq('id', transaction.id);
  }
  
  static Future<void> deleteTransaction(String id) async {
    await SupabaseService.client.from('transactions').delete().eq('id', id);
  }
  
  static String generateId() => _uuid.v4();
}
