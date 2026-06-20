import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/main/settings/data.dart';
import 'package:infodesk/features/main/settings/widgets/settings_card_group.dart';
import 'package:share_plus/share_plus.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final allItems = SettingsObject.items;

    // Group 1: Oylik obuna tariflari
    final group1 = allItems.isNotEmpty ? [allItems[0]] : <SettingsObject>[];

    // Group 2: Dastur ko'rinishi, Asosiy til, Yozuvlar o'lchami, Dasturni yangilash
    final group2 = allItems.length >= 5 ? allItems.sublist(1, 5) : <SettingsObject>[];

    // Group 3: Loyihani qo'llab-quvvatlang, Biz bilan aloqa, Dasturni baholang, Dasturni ulashing, Telegram kanalga qo'shiling
    // Filtering duplicates to match the screenshot exactly (which only has one "Dasturni ulashing")
    final group3Raw = allItems.length > 5 ? allItems.sublist(5) : <SettingsObject>[];
    final group3 = <SettingsObject>[];
    for (final item in group3Raw) {
      if (!group3.any((element) => element.title == item.title)) {
        group3.add(item);
      }
    }

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xffF2F4F7),
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark ? Colors.white : Colors.black,
            size: 20,
          ),
          onPressed: () => context.router.maybePop(),
        ),
        title: Text(
          'Sozlamalar',
          style: AppTextStyle.bold18().copyWith(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.share_outlined,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {
              Share.share('Infodesk ilovasini yuklab oling!');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            if (group1.isNotEmpty)
              SettingsCardGroup(
                items: group1,
                onTap: (item) => _handleOnTap(context, item),
              ),
            if (group2.isNotEmpty)
              SettingsCardGroup(
                items: group2,
                onTap: (item) => _handleOnTap(context, item),
              ),
            if (group3.isNotEmpty)
              SettingsCardGroup(
                items: group3,
                onTap: (item) => _handleOnTap(context, item),
              ),
          ],
        ),
      ),
    );
  }

  void _handleOnTap(BuildContext context, SettingsObject item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${item.title} bosildi')),
    );
  }
}
