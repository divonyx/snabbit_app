class TermsNestedItem {
  final String marker;
  final String? title;
  final String description;

  const TermsNestedItem({
    required this.marker,
    this.title,
    required this.description,
  });
}

class TermsSectionItem {
  final String marker;
  final String text;
  final String? boldHighlight;
  final List<TermsNestedItem>? nestedItems;

  const TermsSectionItem({
    required this.marker,
    required this.text,
    this.boldHighlight,
    this.nestedItems,
  });
}

class TermsSection {
  final String sectionNumber;
  final String title;
  final List<TermsSectionItem> items;

  const TermsSection({
    required this.sectionNumber,
    required this.title,
    required this.items,
  });
}

class TermsData {
  final String pageTitle;
  final String heading;
  final String lastUpdated;
  final List<String> introParagraphs;
  final List<TermsSection> sections;

  const TermsData({
    required this.pageTitle,
    required this.heading,
    required this.lastUpdated,
    required this.introParagraphs,
    required this.sections,
  });
}
