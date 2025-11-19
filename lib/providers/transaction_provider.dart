import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';

final transactionsProvider = FutureProvider<List<TransactionModel>>((ref) async {
  return await TransactionService.getTransactions();
});

class TransactionNotifier extends StateNotifier<AsyncValue<List<TransactionModel>>> {
  TransactionNotifier() : super(const AsyncValue.loading()) {
    loadTransactions();
  }
  
  Future<void> loadTransactions() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await TransactionService.getTransactions();
    });
  }
  
  Future<void> addTransaction(TransactionModel transaction) async {
    await TransactionService.addTransaction(transaction);
    await loadTransactions();
  }
  
  Future<void> updateTransaction(TransactionModel transaction) async {
    await TransactionService.updateTransaction(transaction);
    await loadTransactions();
  }
  
  Future<void> deleteTransaction(String id) async {
    await TransactionService.deleteTransaction(id);
    await loadTransactions();
  }
}

final transactionNotifierProvider = 
    StateNotifierProvider<TransactionNotifier, AsyncValue<List<TransactionModel>>>((ref) {
  return TransactionNotifier();
});
