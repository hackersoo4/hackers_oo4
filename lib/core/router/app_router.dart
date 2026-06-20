import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/widgets/not_internet_page.dart';
import 'package:infodesk/core/widgets/server_error_page.dart';
import 'package:infodesk/features/all_componenets/all_components_page.dart';
import 'package:infodesk/features/all_componenets/sections/product_page.dart';
import 'package:infodesk/features/biletlar/all_questions_page.dart';
import 'package:infodesk/features/biletlar/biletlar_page.dart';
import 'package:infodesk/features/biletlar/bilet_test_page.dart';
import 'package:infodesk/features/main/main_page.dart';
import 'package:infodesk/features/main/settings/settings_page.dart';
import 'package:infodesk/features/splash/splash_page.dart';
import 'package:flutter/material.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> routes = [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: MainRoute.page),
    AutoRoute(page: NotInternetRoute.page),
    AutoRoute(page: ServerErrorRoute.page),
    AutoRoute(page: ProductsRoute.page),
    AutoRoute(page: BiletlarRoute.page),
    AutoRoute(page: BiletTestRoute.page),
    AutoRoute(page: AllQuestionsRoute.page),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(
      page: AllComponentsRoute.page, //
      path: '/test/:id',
    ), //
  ];
}
