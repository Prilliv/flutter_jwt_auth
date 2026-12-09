import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message = 'Unknown error';
    
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      message = 'Connection timeout. Please check your internet.';
    } else if (err.type == DioExceptionType.badResponse) {
      final statusCode = err.response?.statusCode;
      if (statusCode == 400) {
        message = 'Bad request. Please check your data.';
      } else if (statusCode == 401) {
        message = 'Unauthorized. Please login again.';
      } else if (statusCode == 404) {
        message = 'Resource not found.';
      } else if (statusCode == 500) {
        message = 'Server error. Try again later.';
      } else {
        message = err.response?.data['error'] ?? 'Request failed';
      }
    } else if (err.type == DioExceptionType.connectionError) {
      message = 'No internet connection.';
    }

    // You can show snackbar or log here
    print('Centralized Error: $message');

    // Create a custom exception or just pass
    super.onError(err, handler);
  }
}
