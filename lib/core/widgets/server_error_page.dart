import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/widgets/responsive_section.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ServerErrorPage extends ResponsiveSection {
  const ServerErrorPage({super.key});

  @override
  Widget buildMobile(BuildContext context) {
    final primaryColor = StaticColors.primary;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        Navigator.of(context).pop(true);
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => context.router.maybePop(true)),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: context.screenWidth * 0.5,
                  decoration: BoxDecoration(color: primaryColor.withAlpha(30), shape: BoxShape.circle),
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [Icon(Icons.search_off_rounded, size: 120, color: primaryColor.withAlpha(126))],
                    ),
                  ),
                ),
                SizedBox(height: context.size35),
                Text(
                  "Tizimda nosozlik yuz berdi",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.medium24(), //
                ),
                SizedBox(height: context.size16),
                Text(
                  "Texnik xatolik tufayli so‘rovingizni bajarib bo‘lmadi. Mutaxassislarimiz muammoni bartaraf etish ustida ishlamoqda. Iltimos, sahifani yangilang yoki birozdan so‘ng qayta urinib ko‘ring.",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.regular16(color: Colors.grey.shade600), //
                ),
                SizedBox(height: 50),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => context.router.maybePop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                    ),
                    child: Text("Qayta urinish", style: AppTextStyle.light18()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget buildTablet(BuildContext context) {
    final primaryColor = StaticColors.primary;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        Navigator.of(context).pop(true);
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => context.router.maybePop(true)),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 150),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: context.screenWidth * 0.3,
                  decoration: BoxDecoration(color: primaryColor.withAlpha(30), shape: BoxShape.circle),
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [Icon(Icons.search_off_rounded, size: 120, color: primaryColor.withAlpha(126))],
                    ),
                  ),
                ),
                SizedBox(height: context.size35),
                Text(
                  "Tizimda nosozlik yuz berdi",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.medium28(), //
                ),
                SizedBox(height: context.size16),
                Text(
                  "Texnik xatolik tufayli so‘rovingizni bajarib bo‘lmadi. Mutaxassislarimiz muammoni bartaraf etish ustida ishlamoqda. Iltimos, sahifani yangilang yoki birozdan so‘ng qayta urinib ko‘ring.",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.regular20(color: Colors.grey.shade600), //
                ),
                SizedBox(height: 50),
                SizedBox(
                  width: double.infinity,
                  height: 70,
                  child: ElevatedButton(
                    onPressed: () => context.router.maybePop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                    ),
                    child: Text("Qayta urinish", style: AppTextStyle.light18()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
