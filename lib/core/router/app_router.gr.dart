// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AllComponentsPage]
class AllComponentsRoute extends PageRouteInfo<AllComponentsRouteArgs> {
  AllComponentsRoute({
    Key? key,
    required String id,
    List<PageRouteInfo>? children,
  }) : super(
         AllComponentsRoute.name,
         args: AllComponentsRouteArgs(key: key, id: id),
         rawPathParams: {'id': id},
         initialChildren: children,
       );

  static const String name = 'AllComponentsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<AllComponentsRouteArgs>(
        orElse: () => AllComponentsRouteArgs(id: pathParams.getString('id')),
      );
      return AllComponentsPage(key: args.key, id: args.id);
    },
  );
}

class AllComponentsRouteArgs {
  const AllComponentsRouteArgs({this.key, required this.id});

  final Key? key;

  final String id;

  @override
  String toString() {
    return 'AllComponentsRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AllComponentsRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [AllQuestionsPage]
class AllQuestionsRoute extends PageRouteInfo<void> {
  const AllQuestionsRoute({List<PageRouteInfo>? children})
    : super(AllQuestionsRoute.name, initialChildren: children);

  static const String name = 'AllQuestionsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AllQuestionsPage();
    },
  );
}

/// generated route for
/// [BiletTestPage]
class BiletTestRoute extends PageRouteInfo<BiletTestRouteArgs> {
  BiletTestRoute({
    Key? key,
    int? biletId,
    BiletTestMode mode = BiletTestMode.ticket,
    int? startQuestionId,
    List<PageRouteInfo>? children,
  }) : super(
         BiletTestRoute.name,
         args: BiletTestRouteArgs(
           key: key,
           biletId: biletId,
           mode: mode,
           startQuestionId: startQuestionId,
         ),
         initialChildren: children,
       );

  static const String name = 'BiletTestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BiletTestRouteArgs>(
        orElse: () => const BiletTestRouteArgs(),
      );
      return BiletTestPage(
        key: args.key,
        biletId: args.biletId,
        mode: args.mode,
        startQuestionId: args.startQuestionId,
      );
    },
  );
}

class BiletTestRouteArgs {
  const BiletTestRouteArgs({
    this.key,
    this.biletId,
    this.mode = BiletTestMode.ticket,
    this.startQuestionId,
  });

  final Key? key;

  final int? biletId;

  final BiletTestMode mode;

  final int? startQuestionId;

  @override
  String toString() {
    return 'BiletTestRouteArgs{key: $key, biletId: $biletId, mode: $mode, startQuestionId: $startQuestionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BiletTestRouteArgs) return false;
    return key == other.key &&
        biletId == other.biletId &&
        mode == other.mode &&
        startQuestionId == other.startQuestionId;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      biletId.hashCode ^
      mode.hashCode ^
      startQuestionId.hashCode;
}

/// generated route for
/// [BiletlarPage]
class BiletlarRoute extends PageRouteInfo<void> {
  const BiletlarRoute({List<PageRouteInfo>? children})
    : super(BiletlarRoute.name, initialChildren: children);

  static const String name = 'BiletlarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BiletlarPage();
    },
  );
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainPage();
    },
  );
}

/// generated route for
/// [NotInternetPage]
class NotInternetRoute extends PageRouteInfo<NotInternetRouteArgs> {
  NotInternetRoute({
    Key? key,
    required VoidCallback onRetry,
    List<PageRouteInfo>? children,
  }) : super(
         NotInternetRoute.name,
         args: NotInternetRouteArgs(key: key, onRetry: onRetry),
         initialChildren: children,
       );

  static const String name = 'NotInternetRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NotInternetRouteArgs>();
      return NotInternetPage(key: args.key, onRetry: args.onRetry);
    },
  );
}

class NotInternetRouteArgs {
  const NotInternetRouteArgs({this.key, required this.onRetry});

  final Key? key;

  final VoidCallback onRetry;

  @override
  String toString() {
    return 'NotInternetRouteArgs{key: $key, onRetry: $onRetry}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NotInternetRouteArgs) return false;
    return key == other.key && onRetry == other.onRetry;
  }

  @override
  int get hashCode => key.hashCode ^ onRetry.hashCode;
}

/// generated route for
/// [ProductsPage]
class ProductsRoute extends PageRouteInfo<void> {
  const ProductsRoute({List<PageRouteInfo>? children})
    : super(ProductsRoute.name, initialChildren: children);

  static const String name = 'ProductsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProductsPage();
    },
  );
}

/// generated route for
/// [ServerErrorPage]
class ServerErrorRoute extends PageRouteInfo<void> {
  const ServerErrorRoute({List<PageRouteInfo>? children})
    : super(ServerErrorRoute.name, initialChildren: children);

  static const String name = 'ServerErrorRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ServerErrorPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}
