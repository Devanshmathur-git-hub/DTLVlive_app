import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/listing_model.dart';
import '../services/listing_service.dart';

final listingsProvider = FutureProvider<List<ListingModel>>((ref) async {
  return ListingService().getListings();
});

final listingSearchProvider = StateProvider<String>((ref) => '');
final listingCategoryProvider = StateProvider<String?>((ref) => null);
