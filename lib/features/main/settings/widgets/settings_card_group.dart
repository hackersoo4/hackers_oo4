import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/features/main/settings/data.dart';

class SettingsCardGroup extends StatelessWidget {
  final List<SettingsObject> items;
  final Function(SettingsObject) onTap;

  const SettingsCardGroup({
    super.key,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff1C1C1E) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xffE8ECEF),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isLast = index == items.length - 1;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () => onTap(item),
                borderRadius: _getBorderRadius(index, items.length),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xff007AFF,
                          ).withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: item.icon.svg(color: const Color(0xff007AFF)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.medium14(
                            color: isDark
                                ? Colors.white
                                : const Color(0xff1F2937),
                            size: 15,
                          ),
                        ),
                      ),
                      if (item.subtitle != null) ...[
                        const SizedBox(width: 8),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 118),
                          child: Text(
                            item.subtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? Colors.grey[400]
                                  : Colors.grey[500],
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Icon(
                        Icons.chevron_right,
                        color: isDark ? Colors.grey[600] : Colors.grey[400],
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                Divider(
                  height: 1,
                  thickness: 0.5,
                  indent: 66,
                  endIndent: 14,
                  color: isDark ? Colors.grey[800] : const Color(0xffE5E7EB),
                ),
            ],
          );
        }),
      ),
    );
  }

  BorderRadius _getBorderRadius(int index, int total) {
    if (total == 1) {
      return BorderRadius.circular(16);
    }
    if (index == 0) {
      return const BorderRadius.vertical(top: Radius.circular(16));
    }
    if (index == total - 1) {
      return const BorderRadius.vertical(bottom: Radius.circular(16));
    }
    return BorderRadius.zero;
  }
}
