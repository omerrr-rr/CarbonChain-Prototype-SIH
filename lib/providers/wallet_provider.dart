import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../services/mock_data_service.dart';

class WalletProvider extends ChangeNotifier {
  final List<Transaction> _transactions = MockDataService.getTransactions();

  List<Transaction> get transactions => _transactions;

  double get totalCredits => _transactions
      .where((t) => t.type == TransactionType.earned)
      .fold(0.0, (sum, transaction) => sum + transaction.credits);
}
