import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';

class AuthService {
  final DioClient dioClient;

  AuthService(this.dioClient);

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await dioClient.post('/login', data: {
        'email': email,
        'password': password,
      });
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw Exception(e.response?.data['error'] ?? 'Login failed');
    }
  }

  Future<Map<String, dynamic>> register(String email, String password) async {
    try {
      final response = await dioClient.post('/register', data: {
        'email': email,
        'password': password,
      });
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw Exception(e.response?.data['error'] ?? 'Registration failed');
    }
  }
}
