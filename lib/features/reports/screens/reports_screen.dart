import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBg,
      appBar: AppBar(
        backgroundColor: AppColors.sidebarBg,
        title: Text(
          'Reports',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(title: 'Monthly Overview'),
            const SizedBox(height: 12),
            _buildMonthCards(),
            const SizedBox(height: 24),
            _SectionTitle(title: 'Growth Metrics'),
            const SizedBox(height: 12),
            _buildGrowthMetrics(),
            const SizedBox(height: 24),
            _SectionTitle(title: 'Category Performance'),
            const SizedBox(height: 12),
            _buildCategoryPerformance(),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthCards() {
    final data = [
      _ReportCard(title: 'New Listings', value: '+328', subtitle: 'vs last month', color: AppColors.accentBlue, icon: Icons.add_business_rounded),
      _ReportCard(title: 'New Reviews', value: '+142', subtitle: 'vs last month', color: AppColors.accentGreen, icon: Icons.star_rounded),
      _ReportCard(title: 'New Businesses', value: '+47', subtitle: 'vs last month', color: AppColors.accentOrange, icon: Icons.business_center_rounded),
      _ReportCard(title: 'Profile Views', value: '+8.3K', subtitle: 'vs last month', color: AppColors.accentPurple, icon: Icons.visibility_rounded),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.4,
      ),
      itemCount: data.length,
      itemBuilder: (_, i) => _ReportMetricCard(card: data[i]),
    );
  }

  Widget _buildGrowthMetrics() {
    final metrics = [
      ('Active Users', '2,341', Icons.people_rounded, 0.72),
      ('Engagement Rate', '68.4%', Icons.trending_up_rounded, 0.68),
      ('Avg. Session', '4m 32s', Icons.timer_rounded, 0.54),
      ('Conversion', '12.3%', Icons.check_circle_rounded, 0.35),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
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
        children: metrics.map((m) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.accentBlueLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(m.$3, color: AppColors.accentBlue, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            m.$1,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            m.$2,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: m.$4,
                          backgroundColor: const Color(0xFFF4F5F9),
                          valueColor: const AlwaysStoppedAnimation(Color(0xFF4E9CFF)),
                          minHeight: 5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryPerformance() {
    final cats = [
      ('Restaurants', 422, 0.45),
      ('Retail', 342, 0.36),
      ('Entertainment', 128, 0.25),
      ('Art & Culture', 87, 0.18),
      ('Nightlife', 64, 0.14),
    ];

    const colors = [
      Color(0xFFFF8C42), Color(0xFF4E9CFF), Color(0xFF8C62FF),
      Color(0xFFFF4ECD), Color(0xFFFFBE21),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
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
        children: List.generate(cats.length, (i) {
          final cat = cats[i];
          final color = colors[i % colors.length];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    cat.$1,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: cat.$3,
                      backgroundColor: const Color(0xFFF4F5F9),
                      valueColor: AlwaysStoppedAnimation(color),
                      minHeight: 8,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 36,
                  child: Text(
                    '${cat.$2}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _ReportCard {
  final String title, value, subtitle;
  final Color color;
  final IconData icon;
  const _ReportCard({required this.title, required this.value, required this.subtitle, required this.color, required this.icon});
}

class _ReportMetricCard extends StatelessWidget {
  final _ReportCard card;
  const _ReportMetricCard({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: card.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(card.icon, color: card.color, size: 18),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card.value,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                card.title,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
