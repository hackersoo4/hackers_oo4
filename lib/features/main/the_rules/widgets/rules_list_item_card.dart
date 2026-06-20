import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/main/the_rules/rules_grid_object.dart';

class RulesListItemCard extends StatelessWidget {
  const RulesListItemCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  final RulesGridObject item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.white,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: AppTextStyle.semibold16(
                    color: const Color(0xff16181D),
                    size: 15.5,
                  ).copyWith(height: 1.25),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: context.colors.inactive,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
