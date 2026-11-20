class PolicySectionItem {
  final String itemNumber;
  final String text;

  const PolicySectionItem({
    required this.itemNumber,
    required this.text,
  });
}

class PolicySection {
  final String title;
  final List<PolicySectionItem> items;

  const PolicySection({
    required this.title,
    required this.items,
  });
}

class RefundPolicyData {
  final String pageTitle;
  final String heading;
  final String lastUpdated;
  final String noticeText;
  final List<String> introParagraphs;
  final List<PolicySection> sections;
  final String? footerNotice;

  const RefundPolicyData({
    required this.pageTitle,
    required this.heading,
    required this.lastUpdated,
    required this.noticeText,
    required this.introParagraphs,
    required this.sections,
    this.footerNotice,
  });
}
