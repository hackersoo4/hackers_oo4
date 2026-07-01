import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/services/deep_link/deep_link_service.dart';
import 'package:infodesk/core/theme/theme_extension.dart';
import 'package:infodesk/core/widgets/display/display_initializer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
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
  static const _themeModeKey = 'theme_mode';
  static final ValueNotifier<ThemeMode> themeModeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  static void setThemeMode(ThemeMode mode) {
    themeModeNotifier.value = mode;
    Hive.box('storage').put(_themeModeKey, mode.name);
  }

  @override
  void initState() {
    super.initState();
    final savedThemeMode = Hive.box('storage').get(_themeModeKey);
    if (savedThemeMode == ThemeMode.dark.name) {
      themeModeNotifier.value = ThemeMode.dark;
    } else if (savedThemeMode == ThemeMode.light.name) {
      themeModeNotifier.value = ThemeMode.light;
    }
    DisplayInitializer.init(navigatorKey: _router.navigatorKey);
    getIt<DeepLinkService>().init(_router);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, themeMode, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: "Avtotest",
          theme: context.lightTheme,
          darkTheme: context.darkTheme,
          themeMode: themeMode,
          routerConfig: _router.config(),
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context).copyWith(boldText: false);
            return MediaQuery(data: mediaQuery, child: child!);
          },
        );
      },
    );
  }
}

class AppThemeController {
  AppThemeController._();

  static ValueNotifier<ThemeMode> get notifier => _MyAppState.themeModeNotifier;

  static void setThemeMode(ThemeMode mode) => _MyAppState.setThemeMode(mode);
}
