import 'package:dio/dio.dart';
import 'dart:convert';
import '../../../core/api_client.dart';
import '../../../core/constants.dart';
import '../../../core/storage_service.dart';
import '../models/listing_model.dart';

class ListingService {
  final Dio _dio = ApiClient.instance.dio;

  Future<List<ListingModel>> getListings({String? category}) async {
    if (AppConstants.demoAuth) {
      final all = await _getLocalListings();
      if (category == null) return all;
      return all.where((e) => e.category == category).toList();
    }

    try {
      final response = await _dio.get(
        '/listings',
        queryParameters: category != null ? {'category': category} : null,
      );
      final data = response.data['data'] ?? response.data;
      if (data is List) {
        return data
            .map((e) => ListingModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return ListingModel.mockList();
    } catch (_) {
      return ListingModel.mockList();
    }
  }

  Future<ListingModel> createListing(ListingModel listing) async {
    if (AppConstants.demoAuth) {
      final list = await _getLocalListings();
      final created = ListingModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: listing.name.trim(),
        category: listing.category,
        address: listing.address.trim(),
        status: listing.status,
        imageUrl: listing.imageUrl.trim(),
        rating: listing.rating,
      );
      list.insert(0, created);
      await StorageService.saveListingsJson(
        jsonEncode(list.map((e) => e.toJson()).toList()),
      );
      return created;
    }

    final response = await _dio.post('/listings', data: listing.toJson());
    final data = response.data['data'] ?? response.data;
    if (data is Map<String, dynamic>) {
      return ListingModel.fromJson(data);
    }
    return listing;
  }

  Future<List<ListingModel>> _getLocalListings() async {
    final jsonStr = await StorageService.getListingsJson();
    if (jsonStr == null || jsonStr.isEmpty) {
      final seed = ListingModel.mockList();
      await StorageService.saveListingsJson(
        jsonEncode(seed.map((e) => e.toJson()).toList()),
      );
      return seed;
    }

    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded is List) {
        return decoded
            .map((e) => ListingModel.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
      }
    } catch (_) {}

    final fallback = ListingModel.mockList();
    await StorageService.saveListingsJson(
      jsonEncode(fallback.map((e) => e.toJson()).toList()),
    );
    return fallback;
  }
}
