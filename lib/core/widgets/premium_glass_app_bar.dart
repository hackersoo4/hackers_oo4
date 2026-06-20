import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';

class PremiumGlassAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PremiumGlassAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.automaticallyImplyLeading = true,
    this.toolbarHeight = 62,
    this.leadingWidth,
    this.bottom,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool automaticallyImplyLeading;
  final double toolbarHeight;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize =>
      Size.fromHeight(toolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? Colors.white : const Color(0xff16181D);

    return AppBar(
      toolbarHeight: toolbarHeight,
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading,
      leadingWidth: leadingWidth,
      actions: actions,
      bottom: bottom,
      title: Text(
        title,
        style: AppTextStyle.bold18().copyWith(color: foreground, height: 1.1),
      ),
      flexibleSpace: _GlassAppBarSurface(isDark: isDark),
    );
  }
}

class PremiumGlassSliverAppBar extends StatelessWidget {
  const PremiumGlassSliverAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.toolbarHeight = 62,
    this.leadingWidth,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final double toolbarHeight;
  final double? leadingWidth;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? Colors.white : const Color(0xff16181D);

    return SliverAppBar(
      pinned: true,
      floating: false,
      snap: false,
      toolbarHeight: toolbarHeight,
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      leading: leading,
      leadingWidth: leadingWidth,
      actions: actions,
      title: Text(
        title,
        style: AppTextStyle.bold18().copyWith(color: foreground, height: 1.1),
      ),
      flexibleSpace: _GlassAppBarSurface(isDark: isDark),
    );
  }
}

class PremiumGlassIconButton extends StatelessWidget {
  const PremiumGlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Material(
            color: Colors.white.withValues(alpha: 0.34),
            child: InkWell(
              onTap: onPressed,
              child: Tooltip(
                message: tooltip ?? '',
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: icon),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassAppBarSurface extends StatelessWidget {
  const _GlassAppBarSurface({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      Colors.black.withValues(alpha: 0.70),
                      const Color(0xff111827).withValues(alpha: 0.50),
                    ]
                  : [
                      Colors.white.withValues(alpha: 0.70),
                      const Color(0xffEEF7FF).withValues(alpha: 0.46),
                      const Color(0xffFBF7FF).withValues(alpha: 0.50),
                    ],
            ),
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.62),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.20 : 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
