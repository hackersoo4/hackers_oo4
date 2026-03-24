import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/widgets/not_internet_page.dart';
import 'package:infodesk/core/widgets/server_error_page.dart';
import 'package:infodesk/features/all_componenets/all_components_page.dart';
import 'package:infodesk/features/splash/splash_page.dart';
import 'package:flutter/material.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> routes = [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: NotInternetRoute.page),
    AutoRoute(page: ServerErrorRoute.page),
    AutoRoute(
      page: AllComponentsRoute.page, //
      path: '/test/:id',
    ), //
  ];
}
