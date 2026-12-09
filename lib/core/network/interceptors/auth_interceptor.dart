import 'package:dio/dio.dart';
import '../../storage/token_storage.dart';
import '../dio_client.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorage tokenStorage;
  final DioClient dioClient;

  AuthInterceptor(this.tokenStorage, this.dioClient);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Try to refresh token
      final refreshed = await _refreshToken();
      if (refreshed) {
        // Retry the original request
        try {
          final response = await dioClient.dio.fetch(err.requestOptions);
          handler.resolve(response);
          return;
        } catch (e) {
          // If retry fails, logout
          await tokenStorage.clearTokens();
        }
      } else {
        await tokenStorage.clearTokens();
      }
    }
    super.onError(err, handler);
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await tokenStorage.getRefreshToken();
      if (refreshToken == null) return false;

      // Note: ReqRes doesn't have real refresh endpoint.
      // In real app: POST /refresh with refreshToken
      // For demo, we simulate success if refresh token exists
      // You can replace with actual call:
      // final response = await dioClient.post('/refresh', data: {'refresh_token': refreshToken});
      // await tokenStorage.saveTokens(accessToken: response.data['access_token'], ...);

      print('Simulating token refresh (ReqRes limitation)');
      // For demo purposes, assume refresh works and keep same token or generate fake
      return true; // In production implement real refresh
    } catch (e) {
      print('Refresh failed: $e');
      return false;
    }
  }
}
