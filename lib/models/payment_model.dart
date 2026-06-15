enum PaymentMethod { bankTransfer, card, wallet, cash }

enum PaymentStatus { pending, processing, completed, failed, refunded }

enum TransactionType { topup, payment, refund }

class PaymentModel {
  final String id;
  final String userId;
  final double amount;
  final PaymentMethod method;
  final PaymentStatus status;
  final TransactionType type;
  final DateTime timestamp;
  final String? reference;
  final Map<String, dynamic>? metadata;
  final String? description;

  PaymentModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.method,
    required this.status,
    required this.type,
    required this.timestamp,
    this.reference,
    this.metadata,
    this.description,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      userId: json['userId'],
      amount: json['amount'].toDouble(),
      method: PaymentMethod.values[json['method']],
      status: PaymentStatus.values[json['status']],
      type: TransactionType.values[json['type']],
      timestamp: DateTime.parse(json['timestamp']),
      reference: json['reference'],
      metadata: json['metadata'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'amount': amount,
      'method': method.index,
      'status': status.index,
      'type': type.index,
      'timestamp': timestamp.toIso8601String(),
      'reference': reference,
      'metadata': metadata,
      'description': description,
    };
  }
}

class TopUpModel {
  final String id;
  final String cardNumber;
  final double amount;
  final double newBalance;
  final DateTime timestamp;
  final PaymentModel payment;

  TopUpModel({
    required this.id,
    required this.cardNumber,
    required this.amount,
    required this.newBalance,
    required this.timestamp,
    required this.payment,
  });
}

class ReceiptModel {
  final String receiptNumber;
  final DateTime date;
  final String transactionId;
  final double amount;
  final PaymentMethod method;
  final String status;
  final Map<String, String>? details;

  const ReceiptModel({
    required this.receiptNumber,
    required this.date,
    required this.transactionId,
    required this.amount,
    required this.method,
    required this.status,
    this.details,
  });

  String get formattedReceiptNumber =>
      'KNG-${date.year}${date.month}${date.day}-$receiptNumber';
}
