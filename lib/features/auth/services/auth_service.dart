import 'package:dio/dio.dart';
import 'dart:convert';
import '../../../core/api_client.dart';
import '../../../core/constants.dart';
import '../../../core/storage_service.dart';
import '../models/auth_model.dart';

class AuthService {
  final Dio _dio = ApiClient.instance.dio;

  Future<AuthUser> login(String email, String password) async {
    if (AppConstants.demoAuth) {
      final user = AuthUser(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: 'Admin User',
        email: email,
        token: 'demo_token',
      );
      await StorageService.saveToken(user.token);
      await StorageService.saveUserJson(jsonEncode(user.toJson()));
      return user;
    }

    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      final user = AuthUser.fromJson(response.data as Map<String, dynamic>);
      if (user.token.isNotEmpty) {
        await StorageService.saveToken(user.token);
        await StorageService.saveUserJson(jsonEncode(user.toJson()));
      }
      return user;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionTimeout) {
        throw Exception(
            'Cannot reach server at ${e.requestOptions.baseUrl}. '
            'Make sure the backend is running and your phone is on the same Wi-Fi.');
      }
      final msg = e.response?.data?['message']?.toString() ??
          e.response?.data?['error']?.toString() ??
          'Login failed. Please check your credentials.';
      throw Exception(msg);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (_) {}
    await StorageService.clearAll();
  }
}
