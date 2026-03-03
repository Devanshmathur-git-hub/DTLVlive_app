import 'package:dio/dio.dart';
import '../../../core/api_client.dart';
import '../models/dashboard_stats_model.dart';

class DashboardService {
  final Dio _dio = ApiClient.instance.dio;

  Future<DashboardStats> getStats() async {
    try {
      final response = await _dio.get('/dashboard/stats');
      return DashboardStats.fromJson(
          response.data as Map<String, dynamic>);
    } catch (_) {
      // Fallback to mock data if API is unavailable
      return DashboardStats.mock();
    }
  }
}
