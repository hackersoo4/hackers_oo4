import 'package:flutter/material.dart';
import 'package:infodesk/features/main/the_rules/rules_grid_object.dart';
import 'package:infodesk/features/main/the_rules/widgets/rules_list_item_card.dart';

class TheRulesPage extends StatelessWidget {
  const TheRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xffF2F4F7),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        itemCount: RulesGridObject.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = RulesGridObject.items[index];
          return RulesListItemCard(
            item: item,
            onTap: () => _onItemTap(context, index),
          );
        },
      ),
    );
  }

  void _onItemTap(BuildContext context, int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${RulesGridObject.items[index].title} keyin qo\'shiladi')),
    );
  }
}
