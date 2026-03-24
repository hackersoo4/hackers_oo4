import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/widgets/circle_btn_widget.dart';
import 'package:infodesk/core/widgets/responsive_appbar.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends ResponsiveAppBar {
  const CustomAppbar({
    super.key,
    super.bottom,
    super.toolbarHeight,
    this.actions,
    this.title,
    this.textColor,
    this.color,
    this.onpress,
    this.isLeading = false,
    this.elevation, //
  });

  final Color? textColor;
  final Color? color;
  final String? title;
  final List<Widget>? actions;
  final VoidCallback? onpress;
  final bool isLeading;
  final double? elevation;

  // ─── Shared builder ───────────────────────────────────────────────────────

  AppBar _buildAppBar(
    BuildContext context, {
    required double titleSize,
    required double leadingPadding,
    required double buttonSize, //
  }) => AppBar(
    surfaceTintColor: Colors.transparent,
    backgroundColor: color ?? StaticColors.primary,
    elevation: elevation ?? 10,
    shadowColor: Colors.black.withAlpha(40),
    toolbarHeight: toolbarHeight,
    scrolledUnderElevation: 10,
    automaticallyImplyLeading: isLeading,
    centerTitle: true,
    leadingWidth: isLeading ? null : leadingPadding + buttonSize + 8,
    leading: isLeading
        ? null
        : Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: leadingPadding),
              child: CircleBtnWidget(onPress: onpress),
            ),
          ),
    title: Text(
      title ?? '',
      style: AppTextStyle.extrabold16(color: textColor, size: titleSize),
    ),
    bottom: bottom,
    actions: actions,
  );

  // ─── Responsive ───────────────────────────────────────────────────────────

  @override
  PreferredSizeWidget buildMobile(BuildContext context) => _buildAppBar(
    context,
    titleSize: context.text16,
    leadingPadding: context.size16,
    buttonSize: context.size35, // CircleBtnWidget mobile size
  );

  @override
  PreferredSizeWidget buildTablet(BuildContext context) => _buildAppBar(
    context,
    titleSize: context.text18,
    leadingPadding: context.size24,
    buttonSize: context.size48, // CircleBtnWidget tablet size
  );
}
