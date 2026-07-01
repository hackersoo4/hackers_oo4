import 'package:flutter/material.dart';
import 'package:infodesk/core/widgets/figma_page_shell.dart';
import 'package:infodesk/features/main/the_rules/road_signs_page.dart';
import 'package:infodesk/features/main/the_rules/rules_grid_object.dart';
import 'package:infodesk/features/main/the_rules/rules_questions_page.dart';
import 'package:infodesk/features/main/the_rules/widgets/rules_list_item_card.dart';

class TheRulesPage extends StatelessWidget {
  const TheRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FigmaPageShell(
      title: 'Qoidalar',
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 120),
        itemCount: RulesGridObject.items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 11),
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
    final item = RulesGridObject.items[index];
    final page = switch (item.route) {
      '/road-signs' => const RoadSignsPage(),
      '/road-markings' => const RulesQuestionsPage(
        mode: RulesQuestionsMode.roadMarkings,
      ),
      '/traffic-rules' => const RulesQuestionsPage(
        mode: RulesQuestionsMode.trafficRules,
      ),
      '/traffic-rules-file' => const RulesQuestionsPage(
        mode: RulesQuestionsMode.rulesFile,
      ),
      _ => null,
    };

    if (page != null) {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    }
  }
}
