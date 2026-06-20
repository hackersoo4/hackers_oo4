import 'package:flutter/material.dart';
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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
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
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      // Icon
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: item.icon.svg(
                          color: const Color(0xff007AFF),
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Title
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: isDark ? Colors.white : const Color(0xff1F2937),
                          ),
                        ),
                      ),
                      // Subtitle / Value on the right
                      if (item.subtitle != null) ...[
                        Text(
                          item.subtitle!,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.grey[400] : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      // Trailing Arrow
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
                  indent: 54, // Align divider with the text start
                  endIndent: 0,
                  color: isDark ? Colors.grey[800] : const Color(0xffE5E7EB),
                ),
            ],
          );
        }),
      ),
    );
  }

  BorderRadius _getBorderRadius(int index, int total) {
    if (total == 1) return BorderRadius.circular(16);
    if (index == 0) return const BorderRadius.vertical(top: Radius.circular(16));
    if (index == total - 1) return const BorderRadius.vertical(bottom: Radius.circular(16));
    return BorderRadius.zero;
  }
}
