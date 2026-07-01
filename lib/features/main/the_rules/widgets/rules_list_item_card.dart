import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/features/main/the_rules/rules_grid_object.dart';

class RulesListItemCard extends StatelessWidget {
  const RulesListItemCard({super.key, required this.item, required this.onTap});

  final RulesGridObject item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsets.only(left: 22, right: 18),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.regular22(
                      color: const Color(0xff242426),
                      size: 21,
                    ).copyWith(height: 1),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 36,
                  color: Color(0xff242426),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
