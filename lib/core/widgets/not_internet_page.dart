import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:infodesk/core/widgets/custom_button.dart';
import 'package:infodesk/core/widgets/responsive_section.dart';
import 'package:infodesk/gen/assets.gen.dart';
import 'package:flutter/material.dart';

@RoutePage()
class NotInternetPage extends ResponsiveSection {
  final VoidCallback onRetry;
  const NotInternetPage({super.key, required this.onRetry});

  @override
  Widget buildMobile(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(38.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.icons.notConnected.svg(
              width: context.screenWidth * 0.5,
              colorFilter: ColorFilter.mode(StaticColors.primary, BlendMode.srcIn), //
            ),
            SizedBox(height: context.size16),
            Text("Whoops!", style: AppTextStyle.bold20(color: Color(0xFFBDC1C6))),
            Text(
              "No Internet connection found. Check your connection or try again.",
              textAlign: TextAlign.center,
              style: AppTextStyle.extrabold14(
                color: Color(0xFFBDC1C6), //
              ),
            ),
            SizedBox(height: context.size35),
            CustomButton(label: "Retry", onPressed: onRetry),
          ],
        ),
      ),
    );
  }

  @override
  Widget buildTablet(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 150),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.icons.notConnected.svg(
              width: context.screenWidth * 0.5,
              colorFilter: ColorFilter.mode(StaticColors.primary, BlendMode.srcIn), //
            ),
            SizedBox(height: context.size16),
            Text("Whoops!", style: AppTextStyle.bold24(color: Color(0xFFBDC1C6))),
            Text(
              "No Internet connection found. Check your connection or try again.",
              textAlign: TextAlign.center,
              style: AppTextStyle.extrabold18(
                color: Color(0xFFBDC1C6), //
              ),
            ),
            SizedBox(height: context.size35),
            CustomButton(
              height: 60,
              textStyle: AppTextStyle.medium22(),
              label: "Retry",
              onPressed: onRetry, //
            ),
          ],
        ),
      ),
    );
  }
}
