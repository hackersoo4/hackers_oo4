class RulesGridObject {
  const RulesGridObject({required this.title, this.route});

  final String title;
  final String? route;

  static const List<RulesGridObject> items = [
    RulesGridObject(
      title: 'Yo\'l belgilari',
      route: '/road-signs',
    ),
    RulesGridObject(
      title: 'Yo\'l chiziqlari',
      route: '/road-markings',
    ),
    RulesGridObject(
      title: 'Yo\'l harakati qoidalari',
      route: '/traffic-rules',
    ),
    RulesGridObject(
      title: 'Yo\'l harakati qoidalari (fayl)',
      route: '/traffic-rules-file',
    ),
  ];
}
