import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../providers/business_provider.dart';
import '../models/business_model.dart';

class BusinessesScreen extends ConsumerWidget {
  const BusinessesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final businessesAsync = ref.watch(businessesProvider);

    return Scaffold(
      backgroundColor: AppColors.mainBg,
      appBar: AppBar(
        backgroundColor: AppColors.sidebarBg,
        title: Text(
          'Businesses',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: businessesAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: Color(0xFFE84C4C)),
        ),
        error: (error, stack) => _buildGrid(BusinessModel.mockList(), ref),
        data: (businesses) => _buildGrid(businesses, ref),
      ),
    );
  }

  Widget _buildGrid(List<BusinessModel> businesses, WidgetRef ref) {
    return RefreshIndicator(
      color: AppColors.brandRed,
      onRefresh: () async => ref.invalidate(businessesProvider),
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: businesses.length,
        itemBuilder: (_, i) => _BusinessCard(
          business: businesses[i],
          rank: i + 1,
        ),
      ),
    );
  }
}

class _BusinessCard extends StatelessWidget {
  final BusinessModel business;
  final int rank;

  const _BusinessCard({required this.business, required this.rank});

  @override
  Widget build(BuildContext context) {
    final initials =
        business.name.split(' ').take(2).map((w) => w[0]).join();

    const accentColors = [
      Color(0xFFFF8C42), Color(0xFF4E9CFF), Color(0xFF8C62FF),
      Color(0xFFFF4ECD), Color(0xFFFFBE21), Color(0xFF3DD598),
    ];
    const accentLights = [
      Color(0xFFFFF3EA), Color(0xFFEAF2FF), Color(0xFFF0EBFF),
      Color(0xFFFFF0FB), Color(0xFFFFF9E6), Color(0xFFE8FBF4),
    ];
    final color = accentColors[(rank - 1) % accentColors.length];
    final lightColor = accentLights[(rank - 1) % accentLights.length];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: lightColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: GoogleFonts.poppins(
                      color: color,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              if (business.isVerified)
                Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: Color(0xFF3DD598),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 13),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            business.name,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            business.category,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.star_rounded,
                      size: 14, color: Color(0xFFFFBE21)),
                  const SizedBox(width: 2),
                  Text(
                    business.rating.toStringAsFixed(1),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Text(
                '${business.reviewCount} reviews',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
