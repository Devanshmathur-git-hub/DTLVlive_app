import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/business_model.dart';
import '../services/business_service.dart';

final businessesProvider = FutureProvider<List<BusinessModel>>((ref) async {
  return BusinessService().getBusinesses();
});

final topBusinessesProvider = FutureProvider<List<BusinessModel>>((ref) async {
  return BusinessService().getTopBusinesses();
});
