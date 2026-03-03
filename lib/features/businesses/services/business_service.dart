import 'package:dio/dio.dart';
import '../../../core/api_client.dart';
import '../models/business_model.dart';

class BusinessService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<BusinessModel>> getBusinesses() async {
    try {
      final response = await _dio.get('/businesses');
      final data = response.data['data'] ?? response.data;
      if (data is List) {
        return data
            .map((e) => BusinessModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return BusinessModel.mockList();
    } catch (_) {
      return BusinessModel.mockList();
    }
  }

  Future<List<BusinessModel>> getTopBusinesses() async {
    try {
      final response = await _dio.get('/businesses/top');
      final data = response.data['data'] ?? response.data;
      if (data is List) {
        return data
            .map((e) => BusinessModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return BusinessModel.mockList();
    } catch (_) {
      return BusinessModel.mockList();
    }
  }
}
