
import 'package:dio/dio.dart';
import 'package:student_manager/core/constants/app_duration.dart';
// import 'package:student_manager/core/constants/app_duration.dart';

class ApiClient {
  ApiClient._();

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://6a4ec053e785c9ef536d1da5.mockapi.io/halo',
      connectTimeout: AppDuration.slow,
      receiveTimeout: AppDuration.slow,
      headers: {
        'Content-Type': 'application/json'
      }
    ),
  );
}