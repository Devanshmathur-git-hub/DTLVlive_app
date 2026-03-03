import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard_stats_model.dart';
import '../services/dashboard_service.dart';

final dashboardProvider = FutureProvider<DashboardStats>((ref) async {
  return DashboardService().getStats();
});
