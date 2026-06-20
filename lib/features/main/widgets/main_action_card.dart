import 'package:flutter/material.dart';
import 'package:infodesk/features/main/models/main_action_item.dart';

class MainActionCard extends StatelessWidget {
  const MainActionCard({super.key, required this.item});

  final MainActionItem item;

  @override
  Widget build(BuildContext context) {
    final isPrimary = item.isPrimary;
    final backgroundColor = isPrimary ? const Color(0xFF2F80ED) : Colors.white;
    final foregroundColor = isPrimary ? Colors.white : const Color(0xFF1F2937);
    final iconBackgroundColor = isPrimary
        ? Colors.white.withValues(alpha: 0.18)
        : const Color(0xFFF1F5FF);

    return Material(
      color: backgroundColor,
      elevation: isPrimary ? 0 : 0.8,
      shadowColor: Colors.black12,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IconBubble(
                icon: item.icon,
                backgroundColor: iconBackgroundColor,
                foregroundColor: isPrimary
                    ? Colors.white
                    : const Color(0xFF2F80ED),
              ),
              const Spacer(),
              Text(
                item.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: foregroundColor,
                  fontSize: 15,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (item.subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  item.subtitle!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foregroundColor.withValues(alpha: 0.75),
                    fontSize: 12,
                    height: 1.25,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _IconBubble extends StatelessWidget {
  const _IconBubble({
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 22, color: foregroundColor),
    );
  }
}
