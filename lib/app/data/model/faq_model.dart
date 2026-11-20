class FaqItem {
  final String id;
  final String category;
  final String question;
  final String answer;
  final String? actionButtonText;
  final String? actionType;

  const FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
    this.actionButtonText,
    this.actionType,
  });
}
