import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/services/deep_link/deep_link_service.dart';
import 'package:infodesk/core/widgets/display/display_initializer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/features/all_componenets/cubit/product_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ProductCubit>()), //
      ],
      child: const MyApp(), //
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _router = getIt<AppRouter>();

  @override
  void initState() {
    super.initState();
    DisplayInitializer.init(navigatorKey: _router.navigatorKey);
    getIt<DeepLinkService>().init(_router);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Bloc shablon",
      routerConfig: _router.config(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context).copyWith(boldText: false);
        return MediaQuery(data: mediaQuery, child: child!);
      },
    );
  }
}
