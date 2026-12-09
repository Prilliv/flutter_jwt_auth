import 'package:flutter/material.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_storage.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final DioClient dioClient;
  final TokenStorage tokenStorage;
  late final AuthService _authService;

  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _user;

  AuthProvider(this.dioClient, this.tokenStorage) {
    _authService = AuthService(dioClient);
  }

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get user => _user;

  Future<void> tryAutoLogin() async {
    final hasToken = await tokenStorage.hasValidToken();
    final remember = await tokenStorage.getRememberMe();
    if (hasToken && remember) {
      _isAuthenticated = true;
      await loadProfile();
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password, bool rememberMe) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _authService.login(email, password);
      await tokenStorage.saveTokens(
        accessToken: result['token'],
        refreshToken: 'demo_refresh_${result['token']}', // simulated
        rememberMe: rememberMe,
      );
      _isAuthenticated = true;
      await loadProfile();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _authService.register(email, password);
      await tokenStorage.saveTokens(
        accessToken: result['token'] ?? 'demo_token',
        refreshToken: 'demo_refresh',
        rememberMe: true,
      );
      _isAuthenticated = true;
      await loadProfile();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadProfile() async {
    try {
      // ReqRes user endpoint
      final response = await dioClient.get('/users/2');
      _user = response.data['data'];
      notifyListeners();
    } catch (e) {
      print('Load profile error: $e');
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      // Simulate update - ReqRes has limited support
      _user = {...?_user, ...data};
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> changePassword(String oldPass, String newPass) async {
    // Simulate
    if (newPass.length >= 8) {
      return true;
    }
    _error = 'Password too short';
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    await tokenStorage.clearTokens();
    _isAuthenticated = false;
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
