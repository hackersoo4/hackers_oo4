import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/widgets/figma_page_shell.dart';
import 'package:infodesk/features/biletlar/bilet_test_page.dart';
import 'package:infodesk/features/main/home/widgets/home_grid_item_card.dart';
import 'package:infodesk/gen/assets.gen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FigmaPageShell(
      title: 'Asosiy',
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 25, 20, 120),
        physics: const ClampingScrollPhysics(),
        itemCount: HomeGridObject.items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.61,
        ),
        itemBuilder: (context, index) {
          final item = HomeGridObject.items[index];
          return HomeGridItemCard(
            item: item,
            isHighlighted: index == HomeGridObject.items.length - 1,
            onTap: () => _openItem(context, index),
          );
        },
      ),
    );
  }

  void _openItem(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.router.push(const BiletlarRoute());
      case 1:
        context.router.push(BiletTestRoute(mode: BiletTestMode.realExam));
      case 2:
        context.router.push(BiletTestRoute(mode: BiletTestMode.random10));
      case 3:
        context.router.push(const AllQuestionsRoute());
      case 4:
        context.router.push(BiletTestRoute(mode: BiletTestMode.saved));
      case 5:
        context.router.push(BiletTestRoute(mode: BiletTestMode.fastPrep));
    }
  }
}

class HomeGridObject {
  final String title;
  final SvgGenImage icon;

  const HomeGridObject({required this.title, required this.icon});

  static final List<HomeGridObject> items = [
    HomeGridObject(
      title: 'Imtihon biletlari\nyangi va eski',
      icon: Assets.icons.home1,
    ),
    HomeGridObject(
      title: 'Imtihon • 20 talik\n(Real)',
      icon: Assets.icons.home2,
    ),
    HomeGridObject(
      title: 'Tasodifiy test\nsavollar • 10 talik',
      icon: Assets.icons.home3,
    ),
    HomeGridObject(
      title: 'Barcha imtihon\nsavollari',
      icon: Assets.icons.home4,
    ),
    HomeGridObject(
      title: 'Saqlab olingan\nsavollar',
      icon: Assets.icons.home5,
    ),
    HomeGridObject(
      title: 'Imtihonga tezkor\ntayyorlov',
      icon: Assets.icons.home6,
    ),
  ];
}

TextStyle figmaCardTextStyle({required Color color}) {
  return AppTextStyle.medium22(color: color, size: 22).copyWith(
    height: 1.17,
    letterSpacing: 0,
  );
}
