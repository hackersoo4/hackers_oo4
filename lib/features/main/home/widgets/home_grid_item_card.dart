import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/main/home/home_page.dart';

class HomeGridItemCard extends StatelessWidget {
  final HomeGridObject item;
  final VoidCallback onTap;

  const HomeGridItemCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              item.icon.svg(),
              const SizedBox(height: 8),
              Text(
                item.title,
                style: AppTextStyle.bold14(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
