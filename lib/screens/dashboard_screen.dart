import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/stat_card_model.dart';
import '../models/category_model.dart';
import '../models/business_model.dart';
import '../widgets/sidebar.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_action_btn.dart';
import '../widgets/category_row.dart';
import '../widgets/business_row.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _activeNavIndex = 0;

  final List<StatCardModel> _statCards = const [
    StatCardModel(
      title: 'Total Listings',
      value: '12,847',
      subtitle: '8.2% this month',
      icon: Icons.store_rounded,
      accentColor: AppColors.accentOrange,
      accentLightColor: AppColors.accentOrangeLight,
    ),
    StatCardModel(
      title: 'Total Views',
      value: '284.3K',
      subtitle: '12.5% this month',
      icon: Icons.visibility_rounded,
      accentColor: AppColors.accentBlue,
      accentLightColor: AppColors.accentBlueLight,
    ),
    StatCardModel(
      title: 'Active Businesses',
      value: '892',
      subtitle: '4.1% this month',
      icon: Icons.business_center_rounded,
      accentColor: AppColors.accentGreen,
      accentLightColor: AppColors.accentGreenLight,
    ),
    StatCardModel(
      title: 'Total Reviews',
      value: '45',
      subtitle: '2.3% this month',
      icon: Icons.star_rounded,
      accentColor: AppColors.accentPurple,
      accentLightColor: AppColors.accentPurpleLight,
    ),
  ];

  final List<CategoryModel> _categories = const [
    CategoryModel(
      name: 'Restaurants',
      count: 422,
      color: Color(0xFFFF8C42),
      icon: Icons.restaurant_rounded,
    ),
    CategoryModel(
      name: 'Retail',
      count: 342,
      color: Color(0xFF4E9CFF),
      icon: Icons.shopping_bag_rounded,
    ),
    CategoryModel(
      name: 'Entertainment',
      count: 128,
      color: Color(0xFF8C62FF),
      icon: Icons.confirmation_number_rounded,
    ),
    CategoryModel(
      name: 'Art & Culture',
      count: 87,
      color: Color(0xFFFF4ECD),
      icon: Icons.palette_rounded,
    ),
    CategoryModel(
      name: 'Nightlife',
      count: 64,
      color: Color(0xFFFFBE21),
      icon: Icons.nightlife_rounded,
    ),
    CategoryModel(
      name: 'Services',
      count: 45,
      color: Color(0xFF3DD598),
      icon: Icons.miscellaneous_services_rounded,
    ),
  ];

  final List<BusinessModel> _topBusinesses = const [
    BusinessModel(
      name: 'The Rustic Kitchen',
      category: 'Restaurant',
      rating: 4.9,
      reviewCount: 312,
      imageUrl: '',
    ),
    BusinessModel(
      name: 'Downtown Arts Gallery',
      category: 'Art & Culture',
      rating: 4.8,
      reviewCount: 198,
      imageUrl: '',
    ),
    BusinessModel(
      name: 'Neon Lounge Club',
      category: 'Nightlife',
      rating: 4.7,
      reviewCount: 254,
      imageUrl: '',
    ),
    BusinessModel(
      name: 'Luxe Boutique Store',
      category: 'Retail',
      rating: 4.6,
      reviewCount: 143,
      imageUrl: '',
    ),
    BusinessModel(
      name: 'City Spa & Wellness',
      category: 'Services',
      rating: 4.5,
      reviewCount: 89,
      imageUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBg,
      body: Row(
        children: [
          // Sidebar
          Sidebar(
            activeIndex: _activeNavIndex,
            onItemSelected: (i) => setState(() => _activeNavIndex = i),
          ),

          // Main content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildStatCards(),
                  const SizedBox(height: 24),
                  _buildQuickActions(),
                  const SizedBox(height: 24),
                  _buildPromoBanner(),
                  const SizedBox(height: 24),
                  _buildBottomRow(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dashboard',
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Welcome back! Here\'s what\'s happening.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        Row(
          children: [
            // Notification bell
            _iconBtn(Icons.notifications_none_rounded),
            const SizedBox(width: 10),
            // Profile avatar
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.brandRed,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person_rounded, color: Colors.white, size: 22),
            ),
          ],
        ),
      ],
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.textPrimary, size: 20),
    );
  }

  Widget _buildStatCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 900
            ? 4
            : constraints.maxWidth > 600
                ? 2
                : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 2.2,
          ),
          itemCount: _statCards.length,
          itemBuilder: (context, index) {
            return StatCard(model: _statCards[index]);
          },
        );
      },
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.add_business_rounded, 'label': 'Add Listing', 'color': AppColors.accentOrange, 'bg': AppColors.accentOrangeLight},
      {'icon': Icons.bar_chart_rounded, 'label': 'View Report', 'color': AppColors.accentBlue, 'bg': AppColors.accentBlueLight},
      {'icon': Icons.people_rounded, 'label': 'Connections', 'color': AppColors.accentGreen, 'bg': AppColors.accentGreenLight},
      {'icon': Icons.star_rate_rounded, 'label': 'Reviews', 'color': AppColors.accentPurple, 'bg': AppColors.accentPurpleLight},
      {'icon': Icons.settings_rounded, 'label': 'Settings', 'color': const Color(0xFFFF4ECD), 'bg': const Color(0xFFFFF0FB)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: actions.map((a) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: QuickActionBtn(
                  icon: a['icon'] as IconData,
                  label: a['label'] as String,
                  color: a['color'] as Color,
                  bgColor: a['bg'] as Color,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1D2E), Color(0xFF2E3250)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.brandRed.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '🔥  Featured',
                    style: GoogleFonts.poppins(
                      color: AppColors.brandRed,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Plan an Amazing\nYour Month!',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Discover top listings, events, and deals\nhappening in your city this month.',
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandRed,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Explore Now',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Decorative illustration
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.accentOrange.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.event_rounded, color: Colors.white, size: 22),
                  ),
                ),
                Positioned(
                  bottom: 14,
                  left: 14,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.place_rounded, color: Colors.white, size: 22),
                  ),
                ),
                const Icon(Icons.explore_rounded, color: Colors.white54, size: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Listings by category
        Expanded(
          flex: 5,
          child: _buildSectionCard(
            title: 'Listings by Category',
            subtitle: 'Total: 1,537',
            child: Column(
              children: _categories
                  .map((c) => CategoryRow(model: c))
                  .toList(),
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Top businesses
        Expanded(
          flex: 6,
          child: _buildSectionCard(
            title: 'Top Businesses',
            subtitle: 'By rating',
            child: Column(
              children: List.generate(
                _topBusinesses.length,
                (i) => BusinessRow(rank: i + 1, model: _topBusinesses[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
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
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Divider(color: const Color(0xFFF1F3F7), height: 16),
          child,
        ],
      ),
    );
  }
}
