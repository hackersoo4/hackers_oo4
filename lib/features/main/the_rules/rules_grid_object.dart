class RulesGridObject {
  const RulesGridObject({required this.title});

  final String title;

  static const List<RulesGridObject> items = [
    RulesGridObject(title: 'Yo\'l belgilari'),
    RulesGridObject(title: 'Yo\'l chiziqlari'),
    RulesGridObject(title: 'Yo\'l harakati qoidalari'),
    RulesGridObject(title: 'Yo\'l harakati qoidalari (fayl)'),
  ];
}
