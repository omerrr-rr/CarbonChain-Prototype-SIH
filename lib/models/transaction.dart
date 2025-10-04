class Transaction {
  final String id;
  final String projectId;
  final double credits;
  final DateTime date;
  final TransactionType type;
  final String description;

  Transaction({
    required this.id,
    required this.projectId,
    required this.credits,
    required this.date,
    required this.type,
    required this.description,
  });
}

enum TransactionType { earned, transferred, purchased }

extension TransactionTypeExtension on TransactionType {
  String get displayName {
    switch (this) {
      case TransactionType.earned:
        return 'Earned';
      case TransactionType.transferred:
        return 'Transferred';
      case TransactionType.purchased:
        return 'Purchased';
    }
  }
}
