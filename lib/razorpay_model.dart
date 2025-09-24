class OrderModel {
  final String id;
  final double amount;
  final String paymentMethod;
  final String paymentStatus;

  OrderModel({
    required this.id,
    required this.amount,
    required this.paymentMethod,
    required this.paymentStatus,
  });
}
