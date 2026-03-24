import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/widgets/responsive_section.dart';
import 'package:flutter/material.dart';

// ─── Enumlar ──────────────────────────────────────────────────────────────────

enum ButtonType {
  filled, // to'liq rang
  outlined, // faqat border
  text, // fonsiz
  gradient, // gradient
}

enum ButtonLoadingType {
  circular, // CircularProgressIndicator (default)
  dots, // Dots animation
}

// ─── CustomButton ─────────────────────────────────────────────────────────────

class CustomButton extends ResponsiveSection {
  const CustomButton({
    super.key,
    required this.label,
    this.onPressed,
    // Type
    this.type = ButtonType.filled,
    this.loadingType = ButtonLoadingType.circular,
    // State
    this.isLoading = false,
    this.isDisabled = false,
    // Colors
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.gradientColors,
    this.loadingColor,
    // Text
    this.textStyle,
    // Size
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius = 12.0,
    this.borderWidth = 1.5,
    // Icon
    this.prefixIcon,
    this.suffixIcon,
  });

  final String label;
  final VoidCallback? onPressed;

  final ButtonType type;
  final ButtonLoadingType loadingType;

  final bool isLoading;
  final bool isDisabled;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final List<Color>? gradientColors;
  final Color? loadingColor;

  final TextStyle? textStyle;

  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final double borderWidth;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget buildMobile(BuildContext context) => _ButtonContent(
    button: this,
    height: height ?? context.size52,
    textStyle: textStyle ?? AppTextStyle.semibold16(),
    iconSize: 20,
    width: width ?? context.screenWidth, //
  );

  @override
  Widget buildTablet(BuildContext context) => _ButtonContent(
    button: this,
    height: height ?? context.size52,
    textStyle: textStyle ?? AppTextStyle.semibold16(),
    iconSize: 20,
    width: width ?? context.screenWidth, //
  );
}

// ─── Button content (StatefulWidget — animation uchun) ────────────────────────

class _ButtonContent extends StatefulWidget {
  const _ButtonContent({
    required this.button,
    required this.height,
    required this.textStyle,
    required this.iconSize,
    required this.width, //
  });

  final CustomButton button;
  final double height;
  final TextStyle textStyle;
  final double iconSize;
  final double width;

  @override
  State<_ButtonContent> createState() => _ButtonContentState();
}

class _ButtonContentState extends State<_ButtonContent> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  CustomButton get b => widget.button;

  bool get _isInteractable => !b.isDisabled && !b.isLoading;

  void _onTapDown(_) {
    if (_isInteractable) _controller.forward();
  }

  void _onTapUp(_) {
    if (_isInteractable) _controller.reverse();
  }

  void _onTapCancel() {
    if (_isInteractable) _controller.reverse();
  }

  // ─── Colors ───────────────────────────────────────────────────────────────

  Color get _bg {
    switch (b.type) {
      case ButtonType.filled:
        return b.backgroundColor ?? StaticColors.primary;
      case ButtonType.outlined:
        return b.backgroundColor ?? StaticColors.white;
      case ButtonType.text:
        return b.backgroundColor ?? StaticColors.white;
      case ButtonType.gradient:
        return Colors.transparent;
    }
  }

  Color get _fg {
    switch (b.type) {
      case ButtonType.filled:
      case ButtonType.gradient:
        return b.foregroundColor ?? Colors.white;
      case ButtonType.outlined:
        return b.backgroundColor ?? StaticColors.primary;
      case ButtonType.text:
        return b.foregroundColor ?? StaticColors.black;
    }
  }

  // ─── Decoration ───────────────────────────────────────────────────────────

  BoxDecoration _decoration() {
    final radius = BorderRadius.circular(b.borderRadius);
    final opacity = b.isDisabled ? 126 : 255;

    if (b.type == ButtonType.gradient) {
      final colors = b.gradientColors ?? const [Color(0xFF2979FF), Color(0xFF00C853)];
      return BoxDecoration(
        gradient: LinearGradient(colors: colors.map((c) => c.withAlpha(opacity)).toList()),
        borderRadius: radius,
      );
    }

    return BoxDecoration(
      color: _bg.withAlpha(opacity),
      borderRadius: radius,
      border: b.type == ButtonType.outlined
          ? Border.all(
              color: (b.borderColor ?? StaticColors.primary).withAlpha(opacity),
              width: b.borderWidth, //
            )
          : null,
    );
  }

  // ─── Loading ──────────────────────────────────────────────────────────────

  Widget _loading() {
    switch (b.loadingType) {
      case ButtonLoadingType.circular:
        return SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(b.loadingColor ?? _fg)));
      case ButtonLoadingType.dots:
        return _DotsIndicator(color: b.loadingColor ?? _fg);
    }
  }

  // ─── Content ──────────────────────────────────────────────────────────────

  Widget _content() {
    final label = Text(b.label, style: widget.textStyle.copyWith(color: _fg));

    final children = <Widget>[
      if (b.suffixIcon != null && !b.isLoading) ...[const SizedBox(width: 8), b.suffixIcon!],
      label,
      if (b.isLoading) ...[_loading(), const SizedBox(width: 10)],
      if (b.prefixIcon != null && !b.isLoading) ...[b.prefixIcon!, const SizedBox(width: 8)],
    ];

    return Row(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children, //
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: _isInteractable ? b.onPressed : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          margin: b.margin,
          padding: b.padding ?? const EdgeInsets.symmetric(horizontal: 24),
          decoration: _decoration(),
          alignment: Alignment.center,
          child: _content(), //
        ),
      ),
    );
  }
}

// ─── Dots indicator ───────────────────────────────────────────────────────────

class _DotsIndicator extends StatefulWidget {
  const _DotsIndicator({required this.color});

  final Color color;

  @override
  State<_DotsIndicator> createState() => _DotsIndicatorState();
}

class _DotsIndicatorState extends State<_DotsIndicator> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 18,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(3, (i) {
            final delay = i / 3;
            final value = ((_controller.value - delay) % 1.0);
            final scale = (value < 0.5 ? 0.5 + value : 1.5 - value).clamp(0.5, 1.0);
            return Transform.scale(
              scale: scale,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
              ),
            );
          }),
        ),
      ),
    );
  }
}
