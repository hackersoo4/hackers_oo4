// ignore_for_file: deprecated_member_use

import 'package:infodesk/core/storage/storage.dart';
import 'package:dio/dio.dart';
import 'package:infodesk/core/constants/constants.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends QueuedInterceptor {
  final Storage _storage;
  final Dio _tokenDio = Dio(BaseOptions(baseUrl: Constants.baseUrl));

  AuthInterceptor(this._storage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _storage.token.call();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      // language
      options.headers['Accept-Language'] = 'en';
    }
    handler.next(options);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    final requestOptions = err.requestOptions;

    // Token eskirgan bo'lsa
    if (response?.statusCode == 401 && (response?.data['code'] == 'token_not_valid' || response?.data['detail'] == 'Given token not valid for any token type')) {
      final refreshToken = _storage.refreshToken.call();

      if (refreshToken == null || refreshToken.isEmpty) {
        return handler.next(err);
      }

      try {
        // 🔁 Tokenni yangilash
        final refreshResponse = await _tokenDio.post(
          '/api/v1/accounts/api/token/refresh/',
          data: {'refresh_token': refreshToken},
          options: Options(
            headers: {'Content-Type': 'application/json'},
          ),
        );

        final newAccessToken = refreshResponse.data['access_token'];

        // Yangi tokenni saqlash
        await _storage.token.set(newAccessToken);

        // 🆕 Eski requestni yangi token bilan qayta yuborish
        final newOptions = Options(
          method: requestOptions.method,
          headers: {
            ...requestOptions.headers,
            'Authorization': 'Bearer $newAccessToken',
          },
        );

        final dio = Dio(BaseOptions(baseUrl: requestOptions.baseUrl));
        final cloneResponse = await dio.request<dynamic>(
          requestOptions.path,
          data: requestOptions.data,
          queryParameters: requestOptions.queryParameters,
          options: newOptions,
        );

        return handler.resolve(cloneResponse);
      } catch (e) {
        // Token yangilashda ham xatolik bo‘lsa
        // print('⚠️ Token refresh failed: $e');
        return handler.next(err);
      }
    }

    return handler.next(err);
  }
}
