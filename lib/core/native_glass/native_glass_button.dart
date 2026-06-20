import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infodesk/core/native_glass/liquid_glass_helper.dart';

class NativeGlassButton extends StatefulWidget {
  const NativeGlassButton({
    super.key,
    required this.symbol,
    required this.onPressed,
    this.size = 40,
    this.tintColor,
    this.fallback,
  });

  final String symbol;
  final VoidCallback? onPressed;
  final double size;
  final Color? tintColor;
  final Widget? fallback;

  @override
  State<NativeGlassButton> createState() => _NativeGlassButtonState();
}

class _NativeGlassButtonState extends State<NativeGlassButton> {
  MethodChannel? _channel;
  late Future<bool> _supportFuture;

  Map<String, dynamic> _createParams(BuildContext context) {
    final tint = widget.tintColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : const Color(0xff16181D));

    return {
      'symbol': widget.symbol,
      'size': widget.size,
      'isDark': Theme.of(context).brightness == Brightness.dark,
      'tintColor': tint.toARGB32(),
    };
  }

  @override
  void initState() {
    super.initState();
    _supportFuture = LiquidGlassHelper.isLiquidGlassSupported();
  }

  @override
  void didUpdateWidget(NativeGlassButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _channel?.invokeMethod('update', _createParams(context));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _supportFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(width: widget.size, height: widget.size);
        }

        if (snapshot.data != true) {
          return widget.fallback ??
              SizedBox(width: widget.size, height: widget.size);
        }

        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            fit: StackFit.expand,
            children: [
              UiKitView(
                viewType: 'NativeGlassButton',
                creationParams: _createParams(context),
                creationParamsCodec: const StandardMessageCodec(),
                onPlatformViewCreated: (id) {
                  _channel = MethodChannel('NativeGlassButton_$id');
                  _channel!.setMethodCallHandler((call) async {
                    if (call.method == 'pressed') {
                      widget.onPressed?.call();
                    }
                  });
                },
              ),
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: widget.onPressed,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
