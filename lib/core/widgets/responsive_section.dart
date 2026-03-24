import 'package:flutter/widgets.dart';

/// Breakpoints — industry standard (Material Design 3)
///
///  < 600px  → Mobile
///  ≥ 600px  → Tablet
/// ≥ 1200px  → Desktop (kelajak uchun)

abstract class ResponsiveSection extends StatelessWidget {
  const ResponsiveSection({super.key});

  // ─── Override qilinadigan metodlar ───────────────────────────────────────

  /// Majburiy — har doim implement qilinishi kerak
  Widget buildMobile(BuildContext context);

  /// Majburiy — har doim implement qilinishi kerak
  Widget buildTablet(BuildContext context);

  /// Optional — kerak bo'lsa override qilinadi,
  /// aks holda [buildTablet] qaytaradi
  Widget buildDesktop(BuildContext context) => buildTablet(context);

  /// Optional — portrait holatida alohida UI kerak bo'lsa override qilinadi,
  /// aks holda asosiy metod qaytaradi
  Widget? buildPortrait(BuildContext context) => null;

  /// Optional — landscape holatida alohida UI kerak bo'lsa override qilinadi,
  /// aks holda asosiy metod qaytaradi
  Widget? buildLandscape(BuildContext context) => null;

  // ─── Breakpoints ─────────────────────────────────────────────────────────

  static const double _mobileBreakpoint = 600.0;
  static const double _desktopBreakpoint = 1200.0;

  // ─── Device type ─────────────────────────────────────────────────────────

  bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < _mobileBreakpoint;

  bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= _mobileBreakpoint && width < _desktopBreakpoint;
  }

  bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width >= _desktopBreakpoint;

  // ─── Orientation ─────────────────────────────────────────────────────────

  bool isPortrait(BuildContext context) => MediaQuery.orientationOf(context) == Orientation.portrait;

  bool isLandscape(BuildContext context) => MediaQuery.orientationOf(context) == Orientation.landscape;

  // ─── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.orientationOf(context);
    final width = MediaQuery.sizeOf(context).width;

    // 1. Orientation override — agar implement qilingan bo'lsa
    if (orientation == Orientation.portrait) {
      final portraitWidget = buildPortrait(context);
      if (portraitWidget != null) return portraitWidget;
    }

    if (orientation == Orientation.landscape) {
      final landscapeWidget = buildLandscape(context);
      if (landscapeWidget != null) return landscapeWidget;
    }

    // 2. Breakpoint asosida
    if (width >= _desktopBreakpoint) return buildDesktop(context);
    if (width >= _mobileBreakpoint) return buildTablet(context);
    return buildMobile(context);
  }
}
