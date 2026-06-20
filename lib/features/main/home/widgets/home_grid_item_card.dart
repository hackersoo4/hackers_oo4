import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/main/home/home_page.dart';

class HomeGridItemCard extends StatelessWidget {
  final HomeGridObject item;
  final VoidCallback onTap;

  const HomeGridItemCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Ink(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.colors.white.withValues(alpha: 0.68),
                    const Color(0xffF7FBFF).withValues(alpha: 0.54),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: context.colors.white.withValues(alpha: 0.62),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff1D4ED8).withValues(alpha: 0.07),
                    blurRadius: 22,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 46, height: 46, child: item.icon.svg()),
                    const SizedBox(height: 18),
                    Flexible(
                      child: Text(
                        item.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bold16(
                          size: 15.5,
                        ).copyWith(height: 1.24),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
