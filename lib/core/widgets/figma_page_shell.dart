import 'package:flutter/material.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/features/main/settings/settings_page.dart';

class FigmaPageShell extends StatelessWidget {
  const FigmaPageShell({
    super.key,
    required this.title,
    required this.child,
    this.leading,
    this.actions,
  });

  final String title;
  final Widget child;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F8),
      body: Column(
        children: [
          _FigmaTopBar(
            title: title,
            leading: leading,
            actions: actions,
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _FigmaTopBar extends StatelessWidget {
  const _FigmaTopBar({
    required this.title,
    this.leading,
    this.actions,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 108,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                bottom: 24,
                child: Text(
                  title,
                  style: AppTextStyle.bold30(
                    color: const Color(0xff242426),
                  ).copyWith(height: 1),
                ),
              ),
              if (leading != null)
                Positioned(
                  left: 20,
                  bottom: 22,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: leading,
                  ),
                ),
              Positioned(
                right: 30,
                bottom: 22,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: actions ?? [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SettingsPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.settings_outlined),
                      color: const Color(0xff242426),
                      iconSize: 34,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 44,
                        height: 44,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
