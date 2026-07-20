import 'package:dio/dio.dart';

class ErrorHandler {
  ErrorHandler._();

  static String errorMessages(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return 'Connection error';
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out';
      case DioExceptionType.badResponse:
        return 'Something went wrong';

      default:
        return 'An unexpected error occurred';
    }
  }
}
