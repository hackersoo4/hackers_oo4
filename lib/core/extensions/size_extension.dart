import 'package:flutter/widgets.dart';

extension ResponsiveSize on BuildContext {
  static const double _designWidth = 393.0;
  static const double _designHeight = 852.0;
  static const double _designPixelRatio = 3.0;
  static const double _designRatio = _designWidth / _designHeight;

  static const double _minFontScale = 0.85;
  static const double _maxFontScale = 1.30;

  MediaQueryData get _mq => MediaQuery.of(this);

  double get screenWidth => _mq.size.width;
  double get screenHeight => _mq.size.height;
  double get pixelRatio => _mq.devicePixelRatio;
  double get statusBarHeight => _mq.padding.top;
  double get bottomBarHeight => _mq.padding.bottom;
  double get aspectRatio => screenWidth / screenHeight;

  double get _baseWidth => screenWidth / _designWidth;
  double get _baseHeight => screenHeight / _designHeight;

  // Ekran turlari
  bool get isNarrow => aspectRatio < 0.42;
  bool get isNormal => aspectRatio >= 0.42 && aspectRatio <= 0.50;
  bool get isWide => aspectRatio > 0.50 && aspectRatio <= 0.75;
  bool get isTablet => aspectRatio > 0.75;

  // ─── Asosiy funksiyalar ───────────────────────────────────────────────────

  double w(double px) => px * _baseWidth;
  double h(double px) => px * _baseHeight;
  double r(double px) => px * _baseWidth;

  /// Pixel ratio + aspect ratio hisobga olingan shrift
  double sp(double px) {
    // Pixel ratio tuzatish: yuqori DPI → shrift kichikroq ko'rinadi → kompensatsiya
    final pixelScale = _baseWidth * (_designPixelRatio / pixelRatio);

    // Aspect ratio tuzatish: uzun ekran → biroz kamaytir
    final ratioFactor = (aspectRatio / _designRatio * 0.3 + 0.7).clamp(_minFontScale, _maxFontScale);

    return (px * pixelScale * ratioFactor).clamp(px * _minFontScale, px * _maxFontScale);
  }

  // ─── Size o'lchamlari ────────────────────────────────────────────────

  double sq(double px) => w(px); // square: width = height = px

  double get size16 => w(16);
  double get size18 => w(18);
  double get size24 => w(24);
  double get size48 => w(48);
  double get size35 => w(35);
  double get size52 => w(52);
  double get size60 => w(60);

  // ─── Shrift o'lchamlari ───────────────────────────────────────────────────

  double get text10 => sp(10);
  double get text12 => sp(12);
  double get text14 => sp(14);
  double get text16 => sp(16);
  double get text18 => sp(18);
  double get text20 => sp(120);
  double get text22 => sp(22);
  double get text24 => sp(24);
  double get text26 => sp(26);
  double get text28 => sp(28);
  double get text30 => sp(30);
  double get text32 => sp(32);

  // ─── Qator balandligi ─────────────────────────────────────────────────────

  double get lineHeightTight => 1.2;
  double get lineHeightNormal => 1.5;
  double get lineHeightRelaxed => 1.75;

  double get trackingTight => -0.5;
  double get trackingNormal => 0.0;
  double get trackingWide => 0.5;

  // ─── Bo'shliqlar ─────────────────────────────────────────────────────────

  double get spaceXS => w(4);
  double get spaceSM => w(8);
  double get spaceMD => w(12);
  double get spaceLG => w(16);
  double get spaceXL => w(24);
  double get space2XL => w(32);
  double get space3XL => w(48);

  // ─── Ikonkalar ───────────────────────────────────────────────────────────

  double get icon16 => r(16);
  double get icon24 => r(24);
  double get icon32 => r(32);

  // ─── Radiuslar ───────────────────────────────────────────────────────────

  double get radius4 => r(4);
  double get radius8 => r(8);
  double get radius16 => r(16);
  double get radius24 => r(24);
}
