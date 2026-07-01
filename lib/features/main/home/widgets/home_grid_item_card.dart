import 'package:flutter/material.dart';
import 'package:infodesk/features/main/home/home_page.dart';

class HomeGridItemCard extends StatelessWidget {
  const HomeGridItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.isHighlighted = false,
  });

  final HomeGridObject item;
  final VoidCallback onTap;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final textColor = isHighlighted ? Colors.white : const Color(0xff242426);
    final iconColor = isHighlighted ? Colors.white : const Color(0xff0A84FF);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            color: isHighlighted ? null : Colors.white,
            gradient: isHighlighted
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff5AB0FF), Color(0xff007AFF)],
                  )
                : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(11, 14, 11, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 42,
                  height: 42,
                  child: item.icon.svg(
                    color: iconColor,
                  ),
                ),
                const Spacer(),
                Text(
                  item.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: figmaCardTextStyle(color: textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
