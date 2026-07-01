// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app_links/app_links.dart' as _i327;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:infodesk/core/di/app_module.dart' as _i998;
import 'package:infodesk/core/di/network_module.dart' as _i1046;
import 'package:infodesk/core/network/auth_interceptor/auth_interceptor.dart'
    as _i793;
import 'package:infodesk/core/router/app_router.dart' as _i604;
import 'package:infodesk/core/services/deep_link/deep_link_service.dart'
    as _i928;
import 'package:infodesk/core/services/image_picker_service.dart' as _i722;
import 'package:infodesk/core/storage/storage.dart' as _i1000;
import 'package:infodesk/core/widgets/display/display.dart' as _i252;
import 'package:infodesk/core/widgets/display/display_impl.dart' as _i469;
import 'package:infodesk/features/all_componenets/cubit/product_cubit.dart'
    as _i394;
import 'package:infodesk/features/all_componenets/data/repositories/product_data_source.dart'
    as _i163;
import 'package:infodesk/features/all_componenets/data/repositories/product_repo.dart'
    as _i247;
import 'package:infodesk/features/main/the_rules/bloc/road_signs_cubit.dart'
    as _i505;
import 'package:infodesk/features/main/the_rules/data/road_signs_repository.dart'
    as _i1031;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final networkModule = _$NetworkModule();
    gh.factory<_i722.ImagePickerService>(() => _i722.ImagePickerService());
    gh.factory<_i1031.RoadSignsRepository>(() => _i1031.RoadSignsRepository());
    gh.singleton<_i327.AppLinks>(() => appModule.appLinks);
    gh.lazySingleton<_i974.Logger>(() => appModule.logger);
    gh.lazySingleton<_i604.AppRouter>(() => appModule.appRouter);
    await gh.lazySingletonAsync<_i1000.Storage>(
      () => _i1000.Storage.create(),
      preResolve: true,
    );
    gh.factory<_i505.RoadSignsCubit>(
      () => _i505.RoadSignsCubit(gh<_i1031.RoadSignsRepository>()),
    );
    gh.singleton<_i928.DeepLinkService>(
      () => _i928.DeepLinkService(gh<_i327.AppLinks>()),
    );
    gh.singleton<_i252.Display>(() => _i469.DisplayImpl());
    gh.lazySingleton<_i793.AuthInterceptor>(
      () => _i793.AuthInterceptor(gh<_i1000.Storage>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(gh<_i793.AuthInterceptor>(), gh<_i974.Logger>()),
    );
    gh.lazySingleton<_i163.ProductRemoteDataSource>(
      () => _i163.ProductRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i247.ProductRepository>(
      () => _i247.ProductRepositoryImpl(gh<_i163.ProductRemoteDataSource>()),
    );
    gh.factory<_i394.ProductCubit>(
      () => _i394.ProductCubit(gh<_i247.ProductRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i998.AppModule {}

class _$NetworkModule extends _i1046.NetworkModule {}
