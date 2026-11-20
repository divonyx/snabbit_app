class RefundItem {
  final String id;
  final String bookingId;
  final String serviceTitle;
  final double amount;
  final String date;
  final String status; // 'Processed', 'Initiated', 'Failed'
  final String refundTo; // 'Wallet', 'Source Account'

  const RefundItem({
    required this.id,
    required this.bookingId,
    required this.serviceTitle,
    required this.amount,
    required this.date,
    required this.status,
    required this.refundTo,
  });
}
