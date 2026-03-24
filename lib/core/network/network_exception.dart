import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException({required this.message, this.statusCode});

  @override
  String toString() => "NetworkException: $message (Status Code: $statusCode)";
}

class ServerException extends NetworkException {
  ServerException({
    required super.message,
    super.statusCode,
  });
}

class CacheException implements Exception {
  final String message;

  CacheException({required this.message});

  @override
  String toString() => "CacheException: $message";
}

class UnexpectedException implements Exception {
  final String message;

  UnexpectedException({this.message = "An unexpected error occurred"});

  @override
  String toString() => "UnexpectedException: $message";
}

class ExceptionHandler {
  static Exception handleException(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return NetworkException(message: "Connection timeout");
        case DioExceptionType.badResponse:
          return ServerException(message: error.response?.statusMessage ?? "Server error", statusCode: error.response?.statusCode);
        case DioExceptionType.cancel:
          return NetworkException(message: "Request cancelled");
        case DioExceptionType.unknown:
          return NetworkException(message: "Unknown network error");
        default:
          return UnexpectedException();
      }
    } else if (error is NetworkException) {
      return error;
    } else if (error is ServerException) {
      return error;
    } else if (error is CacheException) {
      return error;
    } else {
      return UnexpectedException();
    }
  }
}
