import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/features/main/home/widgets/home_grid_item_card.dart';
import 'package:infodesk/gen/assets.gen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        itemCount: 6,
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          childAspectRatio: 1.4,
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final item = HomeGridObject.items.elementAt(index);
          return HomeGridItemCard(
            item: item,
            onTap: () {
              if (index == 0) {
                context.router.push(const BiletlarRoute());
              }
            },
          );
        },
      ),
    );
  }
}

class HomeGridObject {
  final String title;
  final SvgGenImage icon;
  HomeGridObject({required this.title, required this.icon});
  static List<HomeGridObject> items = [
    HomeGridObject(title: "IImtihon biletlari yangi va eski", icon: Assets.icons.home1),
    HomeGridObject(title: "Imtihon ◦ 20 talik (Real)", icon: Assets.icons.home2),
    HomeGridObject(
      title: "Tasodifiy test savollar ◦ 10 talik",
      icon: Assets.icons.home3,
    ),
    HomeGridObject(title: "Barcha imtihon  savollari", icon: Assets.icons.home4),
    HomeGridObject(title: "Saqlab olingan savollar", icon: Assets.icons.home5),
    HomeGridObject(title: "Imtihonga tezkor tayyorlov", icon: Assets.icons.home6),
  ];
}
