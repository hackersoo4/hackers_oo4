import 'package:infodesk/gen/assets.gen.dart';

class SettingsObject {
  final String title;
  final String? subtitle;
  final SvgGenImage icon;

  SettingsObject({required this.title, required this.icon, this.subtitle});

  static List<SettingsObject> items = [
    SettingsObject(
      title: 'Oylik obuna tariflari',
      icon: Assets.icons.set1,
      subtitle: '5 kun bepul • \$3/oy',
    ),
    SettingsObject(
      title: 'Dastur ko`rinishi',
      icon: Assets.icons.set2,
      subtitle: "Yorug‘ / Tungi",
    ),
    SettingsObject(
      title: 'Asosiy til',
      icon: Assets.icons.set3,
      subtitle: "O'zbekcha",
    ),
    SettingsObject(
      title: 'Yozuvlar o`lchami',
      icon: Assets.icons.set4,
      subtitle: "15/16/18",
    ),
    SettingsObject(title: 'Dasturni yangilash', icon: Assets.icons.set5),
    SettingsObject(
      title: 'Loyihani qo`llab-quvvatlang',
      icon: Assets.icons.set6,
      subtitle: 'Karta orqali',
    ),
    SettingsObject(
      title: 'Biz bilan aloqa',
      icon: Assets.icons.set6,
      subtitle: '@n1crm_bot',
    ),
    SettingsObject(title: 'Dasturni baholang', icon: Assets.icons.set7),
    SettingsObject(title: 'Dasturni ulashing', icon: Assets.icons.set8),
    SettingsObject(
      title: 'Telegram kanalga qo`shiling',
      icon: Assets.icons.set10,
      subtitle: '@n1crm_bot',
    ),
  ];
}
