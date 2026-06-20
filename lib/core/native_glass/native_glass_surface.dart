import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infodesk/core/native_glass/liquid_glass_helper.dart';

class NativeGlassSurface extends StatefulWidget {
  const NativeGlassSurface({
    super.key,
    this.cornerRadius = 0,
    this.isInteractive = false,
    this.fallback,
  });

  final double cornerRadius;
  final bool isInteractive;
  final Widget? fallback;

  @override
  State<NativeGlassSurface> createState() => _NativeGlassSurfaceState();
}

class _NativeGlassSurfaceState extends State<NativeGlassSurface> {
  late Future<bool> _supportFuture;

  Map<String, dynamic> _createParams(BuildContext context) {
    return {
      'cornerRadius': widget.cornerRadius,
      'isDark': Theme.of(context).brightness == Brightness.dark,
      'isInteractive': widget.isInteractive,
    };
  }

  @override
  void initState() {
    super.initState();
    _supportFuture = LiquidGlassHelper.isLiquidGlassSupported();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _supportFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return widget.fallback ?? const SizedBox.expand();
        }

        if (snapshot.data != true) {
          return widget.fallback ?? const SizedBox.expand();
        }

        return UiKitView(
          viewType: 'NativeGlassSurface',
          creationParams: _createParams(context),
          creationParamsCodec: const StandardMessageCodec(),
        );
      },
    );
  }
}
