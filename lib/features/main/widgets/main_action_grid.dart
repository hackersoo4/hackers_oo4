import 'package:flutter/material.dart';
import 'package:infodesk/features/main/models/main_action_item.dart';
import 'package:infodesk/features/main/widgets/main_action_card.dart';

class MainActionGrid extends StatelessWidget {
  const MainActionGrid({super.key, required this.items});

  final List<MainActionItem> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.06,
      ),
      itemBuilder: (context, index) => MainActionCard(item: items[index]),
    );
  }
}
