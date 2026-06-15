import '../payment_model.dart';

class PaymentService {
  static final PaymentService _instance = PaymentService._internal();
  factory PaymentService() => _instance;
  PaymentService._internal();

  Future<PaymentModel> processPayment({
    required String userId,
    required double amount,
    required PaymentMethod method,
    Map<String, dynamic>? metadata,
  }) async {
    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));

    return PaymentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      amount: amount,
      method: method,
      status: PaymentStatus.completed,
      type: TransactionType.payment,
      timestamp: DateTime.now(),
      reference: 'REF${DateTime.now().millisecondsSinceEpoch}',
      metadata: metadata,
    );
  }

  Future<PaymentModel> topUpCard({
    required String userId,
    required String cardNumber,
    required double amount,
    required PaymentMethod method,
  }) async {
    // Simulate topup
    await Future.delayed(const Duration(seconds: 2));

    return PaymentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      amount: amount,
      method: method,
      status: PaymentStatus.completed,
      type: TransactionType.topup,
      timestamp: DateTime.now(),
      reference: 'TOP${DateTime.now().millisecondsSinceEpoch}',
      metadata: {'cardNumber': cardNumber},
    );
  }

  Future<List<PaymentModel>> getTransactionHistory(String userId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    return [
      PaymentModel(
        id: '1',
        userId: userId,
        amount: 150,
        method: PaymentMethod.card,
        status: PaymentStatus.completed,
        type: TransactionType.payment,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        description: 'Bus Ticket - M007',
      ),
      PaymentModel(
        id: '2',
        userId: userId,
        amount: 500,
        method: PaymentMethod.bankTransfer,
        status: PaymentStatus.completed,
        type: TransactionType.topup,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        description: 'Card TopUp',
      ),
    ];
  }

  Future<ReceiptModel> generateReceipt(String transactionId) async {
    // Simulate receipt generation
    await Future.delayed(const Duration(seconds: 1));

    return ReceiptModel(
      receiptNumber: 'RCP${DateTime.now().millisecondsSinceEpoch}',
      date: DateTime.now(),
      transactionId: transactionId,
      amount: 150,
      method: PaymentMethod.card,
      status: 'Completed',
      details: {
        'Bus': 'M007',
        'Seat': 'A12',
        'Route': 'Terminus → Vom Junction',
      },
    );
  }

  Future<bool> validatePayment(String transactionId) async {
    // Simulate validation
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
