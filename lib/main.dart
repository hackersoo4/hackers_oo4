import 'package:infodesk/app/app.dart';
import 'package:infodesk/core/di/injection.dart';
// import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  // get itni initial qilamiz
  await configureDependencies();

  // deviceni faqat partrate rejimida ushlab turish uchun kerak
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(
      // runapp ishga tushganda birinchi easylocalization ishga tushadi
      EasyLocalization(
        supportedLocales: const [Locale("uz", "UZ")],
        path: "assets/locales",
        startLocale: const Locale("uz", "UZ"),
        fallbackLocale: const Locale("uz", "UZ"),
        //material appdan tepada turadi
        child: const App(),
        // child:  DevicePreview(
        //   enabled: kDebugMode,
        //   builder: (_) {
        //     return const App();
        //   },
        // ),
      ),
    );
  });
}
//salom